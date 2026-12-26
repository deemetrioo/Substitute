function onCreate()
	for i,k in ipairs({'cidade','obby','castelo'}) do
		makeAnimatedLuaSprite('rua_'..k,'subst/rua_'..k,0,0); addAnimationByPrefix('rua_'..k,'a','rua',24,true); setGraphicSize('rua_'..k,2560,1440); updateHitbox('rua_'..k); setProperty('rua_'..k..'.visible',i==1); addLuaSprite('rua_'..k,false)
	end
end
