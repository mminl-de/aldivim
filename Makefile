M5 ?= m5
FLAGS ?= -p --+ --safe -d danin=0 -d julian=0 -d sergey=0

d danin:
	mkdir -p lua/aldivim
	$(M5) $(FLAGS) -d danin m5/init.m5.lua lua/aldivim/init.lua
	$(M5) $(FLAGS) -d danin m5/keys.m5.lua lua/aldivim/keys.lua
	$(M5) $(FLAGS) -d danin m5/lazy.m5.lua lua/aldivim/lazy.lua
	$(M5) $(FLAGS) -d danin m5/opts.m5.lua lua/aldivim/opts.lua
	$(M5) $(FLAGS) -d danin m5/lsp.m5.lua lua/aldivim/lsp.lua
	$(M5) $(FLAGS) -d danin m5/dap.m5.lua lua/aldivim/dap.lua

j julian:
	mkdir -p lua/aldivim
	$(M5) $(FLAGS) -d julian m5/init.m5.lua lua/aldivim/init.lua
	$(M5) $(FLAGS) -d julian m5/keys.m5.lua lua/aldivim/keys.lua
	$(M5) $(FLAGS) -d julian m5/lazy.m5.lua lua/aldivim/lazy.lua
	$(M5) $(FLAGS) -d julian m5/opts.m5.lua lua/aldivim/opts.lua
	$(M5) $(FLAGS) -d julian m5/lsp.m5.lua lua/aldivim/lsp.lua
	$(M5) $(FLAGS) -d julian m5/dap.m5.lua lua/aldivim/dap.lua
	$(M5) $(FLAGS) -d julian m5/statusline.m5.lua lua/aldivim/statusline.lua

s sergey:
	mkdir -p lua/aldivim
	$(M5) $(FLAGS) -d sergey m5/init.m5.lua lua/aldivim/init.lua
	$(M5) $(FLAGS) -d sergey m5/keys.m5.lua lua/aldivim/keys.lua
	$(M5) $(FLAGS) -d sergey m5/lazy.m5.lua lua/aldivim/lazy.lua
	$(M5) $(FLAGS) -d sergey m5/opts.m5.lua lua/aldivim/opts.lua
	$(M5) $(FLAGS) -d sergey m5/lsp.m5.lua lua/aldivim/lsp.lua
	$(M5) $(FLAGS) -d sergey m5/statusline.m5.lua lua/aldivim/statusline.lua
	rm -f lua/aldivim/dap.lua

root-sergey:
	make sergey
	sudo mkdir /root/.config/nvim
	sudo cp -riv lua /root/.config/nvim/lua
	sudo cp -riv init.lua /root/.config/nvim/init.lua
