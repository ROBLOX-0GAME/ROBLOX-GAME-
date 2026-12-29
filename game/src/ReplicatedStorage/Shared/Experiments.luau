-- Solo Studio. Para comparar, activar el atributo correspondiente en Workspace antes de Play.
local studio=game:GetService("RunService"):IsStudio()
return {
	training=studio and workspace:GetAttribute("BetaEntrenamiento")==true,
	story=studio and workspace:GetAttribute("BetaGuion")==true,
	lines={
		"Era pequeño cuando mis padres desaparecieron. Dejaron una caja cerrada.",
		"Aprendí a reparar relojes. Nunca conseguí que esa caja hiciera tic.",
		"Al cumplir dieciocho años llegué a esta ciudad de relojeros.",
		"Entonces lo escuché. El primer latido venía de la caja.",
	},
}
