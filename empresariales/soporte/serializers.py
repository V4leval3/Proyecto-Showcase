from rest_framework import serializers
from .models import Ticket


class TicketSerializer(serializers.ModelSerializer):
    usuario = serializers.StringRelatedField(read_only=True)

    class Meta:
        model = Ticket
        # El usuario no se pide, se asigna automáticamente en la vista
        fields = ['id', 'usuario', 'asunto', 'mensaje', 'fecha_creacion', 'estado']
        read_only_fields = ['usuario']