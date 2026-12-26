local t={} for i=1,20000 do t[i]={x=i,s='n'..i} end
local s=0 for i=1,#t do s=s+cb(t[i].x)+#t[i].s end
for i=1,300000 do s=s+math.sin(i)*math.floor(i/3)%7 end
local ok,e=pcall(function() error('x') end)
local co=coroutine.wrap(function() for i=1,500 do coroutine.yield(i) end end) for i=1,500 do s=s+co() end
for i=1,2000 do local f=loadstring('return '..i..'+1'); s=s+f(); s=s+#string.format('%d %.2f %s',i,i/3,tostring(ok)):gsub('1','2') end
table.sort(t,function(a,b) return a.s<b.s end)
