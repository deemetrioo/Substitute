function onCreate()
	makeLuaSprite('fundo','subst/deposito',0,0); addLuaSprite('fundo',false)
end
function onCreatePost()
	makeLuaSprite('caixas','subst/esc_caixas',0,0); scaleObject('caixas',1.25,1.25); addLuaSprite('caixas',false)
	setObjectOrder('caixas',getObjectOrder('dadGroup'))
end
