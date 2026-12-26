#include <stdio.h>
#include "lua.h"
#include "lauxlib.h"
#include "lualib.h"
static int cb(lua_State*L){ lua_pushnumber(L,lua_tonumber(L,1)*2); return 1; }
int main(int c,char**v){ setvbuf(stdout,0,_IONBF,0); for(int q=0;q<20;q++){ lua_State*L=luaL_newstate(); if(!L){puts("sem estado");return 2;} luaL_openlibs(L); lua_register(L,"cb",cb);
 if(luaL_dofile(L,v[1])){ printf("erro %s\n",lua_tostring(L,-1)); return 1;} lua_close(L);} puts("PASSOU"); return 0; }
