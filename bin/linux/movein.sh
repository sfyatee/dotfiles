#!/bin/sh

# archlinux.org

# archinstall --config-url demians.org/swamp.json

cd "$TF2"

# hud
if [ ! -d "budhud" ]; then
	jj git clone https://github.com/rbjaxter/budhud.git
else
	jj -R git fetch budhud
fi

budopts='budhud/#customization'
enabled="$budopts/_enabled"
# misc.
# cp -r "$budopts"/bh_player_uicentered/ "$enabled"
cp "$budopts"/bh_chat_lowerleft.res "$enabled"
cp "$budopts"/bh_tournamentpanels_lowered.res "$enabled"
cp "$budopts"/bh_menu_hide{news,stats}.res "$enabled"
# cross
cp "$budopts"/bh_player_healthcross.res "$enabled"
cp -r "$budopts"/bh_targetid_healthcross/ "$enabled"
cp "$budopts"/bh_animate_foreground.txt "$enabled"
rm "$enabled"/bh_targetid_depleting.res
# medic
cp "$budopts"/bh_uber_percentagenearcrosshair.res "$enabled"
cp "$budopts"/bh_medic_rainbowcharge.txt "$enabled"

cd $HOME