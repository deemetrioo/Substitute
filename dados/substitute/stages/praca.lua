function onCreate()
	makeLuaSprite('praca','subst/praca',0,0); addLuaSprite('praca',false)
	makeAnimatedLuaSprite('casa','subst/casa',920,431); addAnimationByPrefix('casa','a','casa',24,false); playAnim('casa','a',true); setProperty('casa.animation.curAnim.paused',true); scaleObject('casa',1.25,1.25); setProperty('casa.visible',false); addLuaSprite('casa',false)
end
