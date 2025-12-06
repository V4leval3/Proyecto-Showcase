from django.contrib import admin
from .models import Ticket


@admin.register(Ticket)
class TicketAdmin(admin.ModelAdmin):
	list_display = ('id', 'asunto', 'usuario', 'estado', 'fecha_creacion')
	list_filter = ('asunto', 'estado', 'fecha_creacion')
	search_fields = ('usuario__username', 'mensaje')
	readonly_fields = ('fecha_creacion',)
	ordering = ('-fecha_creacion',)
	list_editable = ('estado',)

	# Mostrar el mensaje completo en la vista del admin
	fieldsets = (
		(None, {
			'fields': ('usuario', 'asunto', 'mensaje', 'estado', 'fecha_creacion')
		}),
	)

