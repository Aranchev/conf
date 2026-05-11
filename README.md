2. When you want to change something

Instead of editing system files, you always edit your repo:

cd ~/dotfiles/nvim

Then you modify:

Example: change settings
lua/config/options.lua
Example: add plugin
lua/plugins/myplugin.lua

Then:

save file
restart Neovim OR run :Lazy sync

👉 That’s it. No reinstalling anything.

🔁 3. Git becomes your “config history”

You treat your config like code:

git add .
git commit -m "tweak keymaps"
git push

Why this matters:

you can undo broken configs
you can track evolution over time
you can sync machines
🧪 4. Experiment workflow (very important)

Typical flow when trying something new:

edit plugin/config in ~/dotfiles
restart Neovim
test behavior
if good → commit
if bad → revert

Example:

git checkout -- lua/plugins

👉 This is basically “safe experimentation”.

💻 5. New machine workflow (big win of this setup)

On a fresh system:

git clone https://github.com/you/dotfiles ~/dotfiles
bash ~/dotfiles/install.sh

Done.

You instantly get:

Neovim setup
plugins
keymaps
UI config

👉 This is the real reason people use dotfiles.
