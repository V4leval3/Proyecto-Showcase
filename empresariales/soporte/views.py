from django.shortcuts import render
from rest_framework import viewsets
from rest_framework.permissions import IsAuthenticated
from rest_framework.exceptions import PermissionDenied
from .models import Ticket
from .serializers import TicketSerializer


class TicketViewSet(viewsets.ModelViewSet):
    serializer_class = TicketSerializer
    permission_classes = [IsAuthenticated]  # Solo usuarios logueados pueden crear tickets

    # Si el usuario es staff (admin), devolvemos todos los tickets; si no, solo los suyos
    def get_queryset(self):
        user = self.request.user
        if user and user.is_staff:
            return Ticket.objects.all().order_by('-fecha_creacion')
        return Ticket.objects.filter(usuario=user).order_by('-fecha_creacion')

    # Asignar el usuario logueado al ticket automáticamente al crearlo
    def perform_create(self, serializer):
        serializer.save(usuario=self.request.user)

    # Control granular de actualizaciones: solo el staff puede cambiar 'estado'
    def perform_update(self, serializer):
        user = self.request.user
        if 'estado' in serializer.validated_data and not user.is_staff:
            raise PermissionDenied('No tienes permiso para cambiar el estado del ticket')
        serializer.save()