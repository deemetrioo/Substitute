function onCreate()
	makeLuaSprite('praca','subst/praca',0,0); addLuaSprite('praca',false)
	makeLuaSprite('inferno','subst/inferno',0,0); setProperty('inferno.visible',false); addLuaSprite('inferno',false)
	setProperty('praca.color',getColorFromHex('B8B0C8'))
end
