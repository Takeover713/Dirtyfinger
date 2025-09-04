-- Setup vars that are user-dependent.  Can override this function in a sidecar file.
function user_setup()
    state.OffenseMode:options('Normal')
    state.CastingMode:options('Normal','Resistant','Proc','OccultAcumen')
    state.IdleMode:options('Normal', 'PDT', 'TPEat')
	state.HybridMode:options('Normal','PDT')
	state.Weapons:options('None','Akademos','Khatvanga')

	gear.nuke_jse_back = {name="Lugh's Cape",augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10'}}
	
	gear.obi_cure_back = "Tempered Cape +1"
	gear.obi_cure_waist = "Witful Belt"

	gear.obi_low_nuke_waist = "Refoccilation Stone"
	gear.obi_high_nuke_waist = "Refoccilation Stone"
	
		-- Additional local binds
	send_command('bind ^` gs c cycle ElementalMode')
	send_command('bind !` gs c scholar power')
	send_command('bind @` gs c cycle MagicBurstMode')
	send_command('bind ^q gs c weapons Khatvanga;gs c set CastingMode OccultAcumen')
	send_command('bind !q gs c weapons default;gs c reset CastingMode')
	send_command('bind @f10 gs c cycle RecoverMode')
	send_command('bind @f8 gs c toggle AutoNukeMode')
	send_command('bind !pause gs c toggle AutoSubMode') --Automatically uses sublimation and Myrkr.
	send_command('bind @^` input /ja "Parsimony" <me>')
	send_command('bind ^backspace input /ma "Stun" <t>')
	send_command('bind !backspace gs c scholar speed')
	send_command('bind @backspace gs c scholar aoe')
	send_command('bind ^= input /ja "Dark Arts" <me>')
	send_command('bind != input /ja "Light Arts" <me>')
	send_command('bind ^\\\\ input /ma "Protect V" <t>')
	send_command('bind @\\\\ input /ma "Shell V" <t>')
	send_command('bind !\\\\ input /ma "Reraise III" <me>')
	-- send_command('bind !d send @all gs c buff')
	-- send_command('bind !q send @brd //hordelullaby2 <t>')
	-- send_command('bind !a sat alltarget')
	-- send_command('bind ^d send rafleshia gs c oboss')
	-- send_command('bind !s send @whm sacrosanctity')
	-- send_command('bind !f send @others gs c attackbt')

	
    select_default_macro_book()
end

-- Define sets and vars used by this job file.
function init_gear_sets()

    --------------------------------------
    -- Start defining the sets
    --------------------------------------

    -- Precast Sets

    -- Precast sets to enhance JAs

    sets.precast.JA['Tabula Rasa'] = {legs="Peda. Pants +1"}
	sets.precast.JA['Enlightenment'] = {} --body="Peda. Gown +1"

    -- Fast cast sets for spells

    sets.precast.FC = {
	ammo="Incantor Stone",
    head="Psycloth tiara",
    neck="Voltsurge Torque",
    ear1="Loquac. Earring",
    ear2="Enchntr. Earring +1",
    body="Vanir Cotehardie",
    hands="Gende. Gages +1",
    ring1="Prolix Ring",
	ring2="Kishar Ring",
    back="Swith Cape +1",
	waist="Witful belt",
    legs="Artsieq Hose",
    feet="Peda. Loafers +1"}
	
	-- main="Musa",
    -- sub="Giuoco grip",
    -- ammo="Incantor Stone",
    -- head="Peda. M.Board +3",
    -- body="Pinga Tunic +1",
    -- hands="Acad. Bracers +2",
    -- legs="Pinga Pants +1",
    -- feet="Acad. Loafers +1",
    -- neck="Voltsurge Torque",
    -- waist="Embla Sash",
    -- left_ear="Malignance Earring",
    -- right_ear="Loquac. Earring",
    -- left_ring="Prolix Ring",
    -- right_ring="Kishar Ring",
    -- back={ name="Lugh's Cape", augments={'"Fast Cast"+10',}},
		
	sets.precast.FC.Arts = {}

    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {waist="Siegel Sash"})

    sets.precast.FC['Elemental Magic'] = set_combine(sets.precast.FC, {ear1="Barkaro. Earring"})

    sets.precast.FC.Cure = set_combine(sets.precast.FC, {main="Gada",
	sub="Sors Shield",
	ear1="Mendicant's Earring",
	back="Pahtli Cape"})

    sets.precast.FC.Curaga = sets.precast.FC.Cure

    sets.precast.FC.Impact = set_combine(sets.precast.FC['Elemental Magic'], {head=empty,body="Twilight Cloak"})

    -- Weaponskill sets
    -- Default set for any weaponskill that isn't any more specifically defined
    sets.precast.WS['Myrkr'] = {ammo="Staunch Tathlum",
		head="Pixie Hairpin +1",neck="Sanctity Necklace",ear1="Evans Earring",ear2="Etiolation Earring",
		body="Amalric Doublet",hands="Regal Cuffs",ring1="Mephitas's Ring +1",ring2="Mephitas's Ring",
		back="Aurist's Cape +1",waist="Yamabuki-no-Obi",legs="Psycloth Lappas",feet="Medium's Sabots"}

    -- Midcast Sets

	sets.TreasureHunter = set_combine(sets.TreasureHunter, {feet=gear.chironic_treasure_feet})
	
	-- Gear that converts elemental damage done to recover MP.	
	sets.RecoverMP = {body="Seidr Cotehardie"}
	
	-- Gear for Magic Burst mode.
    -- sets.MagicBurst = {main="Akademos",
    -- sub="Elder's Grip +1",
    -- ammo="Pemphredo Tathlum",
    -- head={ name="Merlinic Hood", augments={'Mag. Acc.+24','Magic burst mdg.+10%','"Mag.Atk.Bns."+4',}},
    -- body="Merlinic Jubbah",
    -- hands={ name="Amalric Gages", augments={'INT+10','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    -- legs={ name="Merlinic Shalwar", augments={'Magic burst mdg.+10%','INT+7','Mag. Acc.+10',}},
    -- feet={ name="Merlinic Crackows", augments={'"Mag.Atk.Bns."+17','Magic burst dmg.+9%','INT+15',}},
    -- neck="Mizu. Kubikazari",
    -- waist="Hachirin-no-Obi",
    -- left_ear="Novio Earring",
    -- right_ear="Friomisi Earring",
    -- left_ring="Locus Ring",
    -- right_ring="Mujin Band",
    -- back={ name="Bookworm's Cape", augments={'INT+1','MND+3','Helix eff. dur. +19','"Regen" potency+8',}},}
	
	-- Gear for specific elemental nukes.
	sets.element.Wind = {main="Marin Staff +1"}
	sets.element.Ice = {main="Ngqoqwanb"}
	sets.element.Earth = {neck="Quanpur Necklace"}
	sets.element.Dark = {head="Pixie Hairpin +1",ring2="Archon Ring"}

    sets.midcast.FastRecast = {main=gear.grioavolr_fc_staff,sub="Clerisy Strap +1",ammo="Hasty Pinion +1",
		head="Amalric Coif +1",neck="Voltsurge Torque",ear1="Enchntr. Earring +1",ear2="Loquacious Earring",
		body="Zendik Robe",hands="Gende. Gages +1",ring1="Kishar Ring",ring2="Prolix Ring",
		back="Swith Cape +1",waist="Witful Belt",legs="Psycloth Lappas",feet="Regal Pumps +1"}
		
    sets.midcast.Cure = {
	main="Daybreak",
    sub="Sors Shield",
    ammo="Esper Stone +1",
    head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
    body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
    hands={ name="Peda. Bracers +1", augments={'Enh. "Tranquility" and "Equanimity"',}},
    legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
    feet={ name="Kaykaus Boots +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
    neck="Phalaina Locket",
    waist="Hachirin-no-Obi",
    left_ear="Mendi. Earring",
    right_ear="Calamitous Earring",
    left_ring="Defending Ring",
    right_ring="Prolix Ring",
    back="Fi Follet Cape +1",
	}

    sets.midcast.LightWeatherCure = {main="Chatoyant Staff",sub="Curatio Grip",ammo="Hasty Pinion +1",
        head="Gende. Caubeen +1",neck="Incanter's Torque",ear1="Enchntr. Earring +1",ear2="Loquacious Earring",
        body="Kaykaus Bliaut",hands="Kaykaus Cuffs",ring1="Janniston Ring",ring2="Lebeche Ring",
        back="Twilight Cape",waist="Hachirin-no-Obi",legs="Chironic Hose",feet="Kaykaus Boots"}
		
    sets.midcast.LightDayCure = {main="Serenity",sub="Curatio Grip",ammo="Hasty Pinion +1",
        head="Gende. Caubeen +1",neck="Incanter's Torque",ear1="Enchntr. Earring +1",ear2="Loquacious Earring",
        body="Kaykaus Bliaut",hands="Kaykaus Cuffs",ring1="Janniston Ring",ring2="Lebeche Ring",
        back="Twilight Cape",waist="Hachirin-no-Obi",legs="Chironic Hose",feet="Kaykaus Boots"}

    sets.midcast.Curaga = sets.midcast.Cure

	sets.Self_Healing = {neck="Phalaina Locket",ring1="Kunaji Ring",ring2="Asklepian Ring",waist="Gishdubar Sash"}
	sets.Cure_Received = {neck="Phalaina Locket",ring1="Kunaji Ring",ring2="Asklepian Ring",waist="Gishdubar Sash"}
	sets.Self_Refresh = {back="Grapevine Cape",waist="Gishdubar Sash",feet="Inspirited Boots"}
	
	sets.midcast.Cursna = {main="Oranyan",sub="Clemency Grip",ammo="Hasty Pinion +1",
		head="Amalric Coif +1",neck="Debilis Medallion",ear1="Enchntr. Earring +1",ear2="Loquacious Earring",
		body="Zendik Robe",hands="Hieros Mittens",ring1="Haoma's Ring",ring2="Haoma's Ring",
		back="Swith Cape +1",waist="Witful Belt",legs="Psycloth Lappas",feet="Vanya Clogs"}
		
	sets.midcast.StatusRemoval = set_combine(sets.midcast.FastRecast, {main="Oranyan",sub="Clemency Grip"})

	sets.midcast['Enhancing Magic'] = {
	main="Gada",
	sub="Ammurapi Shield",
	ammo="Savant's Treatise",
    head="Befouled crown",
    neck="Melic Torque",
    ear1="Andoaa Earring",
    body="Pedagogy Gown +1",
    hands="Lurid Mitts",
	ring1="Stikini Ring",
	ring2="Stikini Ring",
    back="Merciful Cape",
    waist="Olympus Sash",
    legs="Acad. Pants +1",
    feet="Regal Pumps +1"}

    sets.midcast.Regen = set_combine(sets.midcast['Enhancing Magic'], {
	main="Bolelabunga",
	sub="Ammurapi Shield",
	head="Arbatel Bonnet +2",
	body="Telchine Chas.",
	hands="Arbatel Bracers +2",
	back="Lugh's Cape",
	legs="Telchine Braconi",
	feet="Telchine Pigaches"})
	
	
	-- main="Musa",
    -- sub="Giuoco grip",
    -- ammo="Pemphredo Tathlum",
    -- head="Arbatel Bonnet +3",
    -- body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
    -- hands="Arbatel Bracers +3",
    -- legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
    -- feet={ name="Telchine Pigaches", augments={'Enh. Mag. eff. dur. +10',}},
    -- neck="Reti Pendant",
    -- waist="Embla Sash",
    -- left_ear="Etiolation Earring",
    -- right_ear="Calamitous Earring",
    -- left_ring="Defending Ring",
    -- right_ring="Vocane Ring",
    -- back={ name="Lugh's Cape", augments={'"Fast Cast"+10',}},
	
	sets.midcast.Haste = set_combine(sets.midcast['Enhancing Magic'], {head="Arbatel Bonnet +2",
	body="Telchine Chas.",
	hands="Arbatel Bracers +2",
	back="Lugh's Cape",
	legs="Telchine Braconi",
	feet="Telchine Pigaches"})

    sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], {neck="Nodens Gorget",ear2="Earthcry Earring",waist="Siegel Sash",legs="Shedir Seraweels"})
	
	sets.midcast.Refresh = set_combine(sets.midcast['Enhancing Magic'], {head="Amalric Coif +1"})
	
	sets.midcast.Aquaveil = set_combine(sets.midcast['Enhancing Magic'], {main="Vadose Rod",sub="Genmei Shield",head="Amalric Coif +1",hands="Regal Cuffs",waist="Emphatikos Rope",legs="Shedir Seraweels"})
	
	sets.midcast.BarElement = set_combine(sets.precast.FC['Enhancing Magic'], {legs="Shedir Seraweels"})

    sets.midcast.Storm = set_combine(sets.midcast['Enhancing Magic'], {feet="Peda. Loafers +1"})

    sets.midcast.Protect = set_combine(sets.midcast['Enhancing Magic'], {ring2="Sheltered Ring"})
    sets.midcast.Protectra = sets.midcast.Protect

    sets.midcast.Shell = set_combine(sets.midcast['Enhancing Magic'], {ring2="Sheltered Ring"})
    sets.midcast.Shellra = sets.midcast.Shell


    -- Custom spell classes

	sets.midcast['Enfeebling Magic'] = {
	main="Akademos",
    sub="Elder's Grip +1",
    ammo="Pemphredo Tathlum",
    head="Befouled Crown",
    body="Vanya Robe",
    hands={ name="Amalric Gages", augments={'INT+10','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    legs="Arbatel Pants",
    feet={ name="Merlinic Crackows", augments={'Mag. Acc.+23 "Mag.Atk.Bns."+23','"Occult Acumen"+6','"Mag.Atk.Bns."+10',}},
    neck="Erra Pendant",
    waist="Hachirin-no-Obi",
    left_ear="Gwati Earring",
    right_ear="Dignitary's Earring",
    left_ring="Stikini Ring",
    right_ring="Stikini Ring",
    back="Altruistic Cape",}
	
	sets.midcast['Enfeebling Magic'].Resistant = {main="Akademos",
    sub="Elder's Grip +1",
    ammo="Pemphredo Tathlum",
    head="Befouled Crown",
    body="Vanya Robe",
    hands="Lurid Mitts",
    legs="Arbatel Pants",
    feet={ name="Merlinic Crackows", augments={'Mag. Acc.+23 "Mag.Atk.Bns."+23','"Occult Acumen"+6','"Mag.Atk.Bns."+10',}},
    neck="Erra Pendant",
    waist="Hachirin-no-Obi",
    left_ear="Gwati Earring",
    right_ear="Dignitary's Earring",
    left_ring="Stikini Ring",
    right_ring="Stikini Ring",
    back="Altruistic Cape",}
		
    sets.midcast.ElementalEnfeeble = set_combine(sets.midcast['Enfeebling Magic'], {}) --head="Amalric Coif +1",ear2="Barkaro. Earring",back=gear.nuke_jse_back,waist="Acuity Belt +1"
    sets.midcast.ElementalEnfeeble.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {}) --head="Amalric Coif +1",ear2="Barkaro. Earring",back=gear.nuke_jse_back,waist="Acuity Belt +1"
	
	sets.midcast.IntEnfeebles = set_combine(sets.midcast['Enfeebling Magic'], {}) --head="Amalric Coif +1",ear1="Barkaro. Earring",back=gear.nuke_jse_back,waist="Acuity Belt +1"
	sets.midcast.IntEnfeebles.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})

	sets.midcast.MndEnfeebles = set_combine(sets.midcast['Enfeebling Magic'], {ring1="Stikini Ring"})
	sets.midcast.MndEnfeebles.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {ring1="Stikini Ring"})
	
	sets.midcast.Dia = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast.Diaga = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast['Dia II'] = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast.Bio = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast['Bio II'] = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	
	sets.midcast['Divine Magic'] = set_combine(sets.midcast['Enfeebling Magic'], {ring1="Stikini Ring",feet=gear.chironic_nuke_feet})

    sets.midcast['Dark Magic'] = {
	main="Akademos", 
    sub="Elder's Grip +1",
    ammo="Pemphredo Tathlum",
    head={ name="Merlinic Hood", augments={'Mag. Acc.+24','Magic burst mdg.+10%','"Mag.Atk.Bns."+4',}},
    body="Merlinic Jubbah",
    hands={ name="Amalric Gages", augments={'INT+10','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    legs="Pedagogy Pants +1",
    feet={ name="Merlinic Crackows", augments={'Mag. Acc.+23 "Mag.Atk.Bns."+23','"Occult Acumen"+6','"Mag.Atk.Bns."+10',}},
    neck="Erra Pendant",
    waist="Hachirin-no-Obi",
    left_ear="Gwati Earring",
    right_ear="Dignitary's Earring",
    left_ring="Stikini Ring",
    right_ring="Stikini Ring",
    back={ name="Bookworm's Cape", augments={'INT+1','MND+3','Helix eff. dur. +19','"Regen" potency+8',}},
	}
	
	-- main="Daybreak",
    -- sub="Ammurapi Shield",
    -- ammo="Pemphredo Tathlum",
    -- head="Acad. Mortar. +1",
    -- body="Acad. Gown +1",
    -- hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
    -- legs="Acad. Pants +1",
    -- feet="Acad. Loafers +1",
    -- neck={ name="Argute Stole +2", augments={'Path: A',}},
    -- waist="Luminary Sash",
    -- left_ear="Regal Earring",
    -- right_ear="Malignance Earring",
    -- left_ring="Stikini Ring +1",
    -- right_ring="Stikini Ring +1",
    -- back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	
	
	

    sets.midcast.Kaustra = {main="Akademos",sub="Niobid Strap",ammo="Pemphredo Tathlum",
        head="Pixie Hairpin +1",neck="Saevus Pendant +1",ear1="Crematio Earring",ear2="Barkaro. Earring",
        body=gear.merlinic_nuke_body,hands="Amalric Gages +1",ring1="Shiva Ring +1",ring2="Archon Ring",
        back=gear.nuke_jse_back,waist="Refoccilation Stone",legs="Merlinic Shalwar",feet=gear.merlinic_nuke_feet}
		
	-- main="Bunzi's Rod",
	-- sub="Ammurapi Shield",
    -- ammo="Pemphredo Tathlum",
    -- head="Pixie Hairpin +1",
    -- body="Agwu's Robe",
    -- hands="Amalric Gages +1",
    -- legs="Almaric Slops +1",
    -- feet="Agwu's pigaches",
    -- neck={ name="Argute Stole +2", augments={'Path: A',}},
    -- waist="Hachirin-no-Obi",
    -- left_ear="Regal Earring",
    -- right_ear="Malignance Earring",
    -- left_ring="Freke Ring",
    -- right_ring="Archon Ring",
    -- back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
		
		
    sets.midcast.Kaustra.Resistant = {main=gear.grioavolr_nuke_staff,sub="Niobid Strap",ammo="Pemphredo Tathlum",
        head=gear.merlinic_nuke_head,neck="Erra Pendant",ear1="Crematio Earring",ear2="Barkaro. Earring",
        body=gear.merlinic_nuke_body,hands="Amalric Gages +1",ring1="Shiva Ring +1",ring2="Shiva Ring +1",
        back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Merlinic Shalwar",feet=gear.merlinic_nuke_feet}

    sets.midcast.Drain = {main="Rubicundity",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
        head="Pixie Hairpin +1",neck="Erra Pendant",ear1="Regal Earring",ear2="Barkaro. Earring",
        body="Chironic Doublet",hands=gear.chironic_enfeeble_hands,ring1="Evanescence Ring",ring2="Archon Ring",
        back=gear.nuke_jse_back,waist="Fucho-no-obi",legs="Chironic Hose",feet=gear.merlinic_aspir_feet}
		
    sets.midcast.Drain.Resistant = {main="Rubicundity",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
        head="Amalric Coif +1",neck="Erra Pendant",ear1="Regal Earring",ear2="Barkaro. Earring",
        body="Chironic Doublet",hands=gear.chironic_enfeeble_hands,ring1="Stikini Ring",ring2="Stikini Ring",
        back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Chironic Hose",feet=gear.merlinic_aspir_feet}

    sets.midcast.Aspir = sets.midcast.Drain
	sets.midcast.Aspir.Resistant = sets.midcast.Drain.Resistant

    sets.midcast.Stun = {
	main="Akademos",
    sub="Elder's Grip +1",
    ammo="Pemphredo Tathlum",
    head={ name="Merlinic Hood", augments={'Mag. Acc.+24','Magic burst mdg.+10%','"Mag.Atk.Bns."+4',}},
    body="Merlinic Jubbah",
    hands={ name="Amalric Gages", augments={'INT+10','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    legs="Pedagogy Pants +1",
    feet={ name="Merlinic Crackows", augments={'Mag. Acc.+23 "Mag.Atk.Bns."+23','"Occult Acumen"+6','"Mag.Atk.Bns."+10',}},
    neck="Erra Pendant",
    waist="Hachirin-no-Obi",
    left_ear="Gwati Earring",
    right_ear="Dignitary's Earring",
    left_ring="Stikini Ring",
    right_ring="Stikini Ring",
    back={ name="Bookworm's Cape", augments={'INT+1','MND+3','Helix eff. dur. +19','"Regen" potency+8',}},}

    sets.midcast.Stun.Resistant = {main="Oranyan",sub="Enki Strap",ammo="Pemphredo Tathlum",
        head="Amalric Coif +1",neck="Erra Pendant",ear1="Regal Earring",ear2="Barkaro. Earring",
        body="Zendik Robe",hands=gear.chironic_enfeeble_hands,ring1="Stikini Ring",ring2="Stikini Ring",
        back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Chironic Hose",feet=gear.merlinic_aspir_feet}

    -- Elemental Magic sets are default for handling low-tier nukes.
    sets.midcast['Elemental Magic'] = {
	main="Bunzi's Rod",
	sub="Ammurapi Shield",
    ammo="Ghastly Tathlum +1",
    head="Peda. M.Board +3",
    body="Arbatel Gown +2",
    hands="Arbatel bracers +2",
	legs="Arbatel pants +2",
    feet="Arbatel loafers +2",
    neck="Argute Stole +2",
    waist="Acuity Belt +1",
    left_ear="Regal Earring",
    right_ear="Malignance Earring",
    left_ring="Freke Ring",
    right_ring="Metamorph ring +1",
    back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	}
	
	-- main="Bunzi's Rod",
	-- sub="Ammurapi Shield",
    -- ammo="Ghastly Tathlum +1",
    -- head="Peda. M.Board +3",
    -- body="Arbatel Gown +3",
	-- hands="Arbatel bracers +3",
	-- legs="Arbatel pants +3",
	-- feet="Arbatel loafers +3",
    -- neck={ name="Argute Stole +2", augments={'Path: A',}},
    -- waist="Acuity Belt +1",
    -- left_ear="Regal Earring",
    -- right_ear="Malignance Earring",
    -- left_ring="Freke Ring",
    -- right_ring="Metamorph ring +1",
    -- back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	
	

    sets.midcast['Elemental Magic'].Resistant = {
	main="Bunzi's Rod",
	sub="Ammurapi Shield",
    ammo="Ghastly Tathlum +1",
    head="Peda. M.Board +3",
    body="Arbatel Gown +2",
    hands="Arbatel bracers +2",
	legs="Arbatel pants +2",
    feet="Arbatel loafers +2",
    neck="Argute Stole +2",
    waist="Acuity Belt +1",
    left_ear="Regal Earring",
    right_ear="Malignance Earring",
    left_ring="Freke Ring",
    right_ring="Metamorph ring +1",
    back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	}
		
    sets.midcast['Elemental Magic'].Fodder = {
	main="Bunzi's Rod",
	sub="Ammurapi Shield",
    ammo="Ghastly Tathlum +1",
    head="Peda. M.Board +3",
    body="Arbatel Gown +2",
    hands="Arbatel bracers +2",
	legs="Arbatel pants +2",
    feet="Arbatel loafers +2",
    neck="Argute Stole +2",
    waist="Acuity Belt +1",
    left_ear="Regal Earring",
    right_ear="Malignance Earring",
    left_ring="Freke Ring",
    right_ring="Metamorph ring +1",
    back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	}
		
    sets.midcast['Elemental Magic'].Proc = {
	main="Bunzi's Rod",
	sub="Ammurapi Shield",
    ammo="Ghastly Tathlum +1",
    head="Peda. M.Board +3",
    body="Arbatel Gown +2",
    hands="Arbatel bracers +2",
	legs="Arbatel pants +2",
    feet="Arbatel loafers +2",
    neck="Argute Stole +2",
    waist="Acuity Belt +1",
    left_ear="Regal Earring",
    right_ear="Malignance Earring",
    left_ring="Freke Ring",
    right_ring="Metamorph ring +1",
    back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	}
		
    sets.midcast['Elemental Magic'].OccultAcumen = {
	main="Bunzi's Rod",
	sub="Ammurapi Shield",
    ammo="Ghastly Tathlum +1",
    head="Peda. M.Board +3",
    body="Arbatel Gown +2",
    hands="Arbatel bracers +2",
	legs="Arbatel pants +2",
    feet="Arbatel loafers +2",
    neck="Argute Stole +2",
    waist="Acuity Belt +1",
    left_ear="Regal Earring",
    right_ear="Malignance Earring",
    left_ring="Freke Ring",
    right_ring="Metamorph ring +1",
    back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	}
	
	-- main="Bunzi's Rod",
	-- sub="Ammurapi Shield",
    -- ammo="Ghastly Tathlum +1",
    -- head="Peda. M.Board +3",
    -- body="Arbatel Gown +3",
	-- hands="Arbatel bracers +3",
	-- legs="Arbatel pants +3",
	-- feet="Arbatel loafers +3",
    -- neck={ name="Argute Stole +2", augments={'Path: A',}},
    -- waist="Acuity Belt +1",
    -- left_ear="Regal Earring",
    -- right_ear="Malignance Earring",
    -- left_ring="Freke Ring",
    -- right_ring="Metamorph ring +1",
    -- back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
			
	-- Gear for Magic Burst mode.
	sets.MagicBurst = {
	main="Bunzi's Rod",
	sub="Ammurapi Shield",
    ammo="Ghastly Tathlum +1",
    head="Peda. M.Board +3",
    body="Arbatel Gown +3",
    hands="Arbatel bracers +3",
    legs="Arbatel pants +3",
	feet="Arbatel loafers +3",
    neck={ name="Argute Stole +2", augments={'Path: A',}},
    waist="Acuity Belt +1",
    left_ear="Regal Earring",
    right_ear="Malignance Earring",
    left_ring="Freke Ring",
    right_ring="Metamorph ring +1",
    back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	}

    sets.HelixBurst = {
	main="Bunzi's Rod",
	sub="Ammurapi Shield",
    ammo="Ghastly Tathlum +1",
    head="Peda. M.Board +3",
    body="Arbatel Gown +3",
    hands="Arbatel bracers +3",
    legs="Arbatel pants +3",
	feet="Arbatel loafers +3",
    neck={ name="Argute Stole +2", augments={'Path: A',}},
    waist="Acuity Belt +1",
    left_ear="Regal Earring",
    right_ear="Malignance Earring",
    left_ring="Mujin Band",
	right_ring="Metamorph ring +1",
    back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	}
		
    sets.ResistantHelixBurst = {
	main="Bunzi's Rod",
	sub="Ammurapi Shield",
    ammo="Ghastly Tathlum +1",
    head="Peda. M.Board +3",
    body="Arbatel Gown +3",
    hands="Arbatel bracers +3",
    legs="Arbatel pants +3",
	feet="Arbatel loafers +3",
    neck={ name="Argute Stole +2", augments={'Path: A',}},
    waist="Acuity Belt +1",
    left_ear="Regal Earring",
    right_ear="Malignance Earring",
    left_ring="Mujin Band",
	right_ring="Metamorph ring +1",
    back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	}
	
	
	
	
    -- Custom refinements for certain nuke tiers
	sets.midcast['Elemental Magic'].HighTierNuke = set_combine(sets.midcast['Elemental Magic'], {})
	sets.midcast['Elemental Magic'].HighTierNuke.Resistant = set_combine(sets.midcast['Elemental Magic'].Resistant, {})
	sets.midcast['Elemental Magic'].HighTierNuke.Fodder = set_combine(sets.midcast['Elemental Magic'].Fodder, {})

	sets.midcast.Helix = {
	main="Bunzi's Rod",
	sub="Ammurapi Shield",
    ammo="Ghastly Tathlum +1",
    head="Peda. M.Board +3",
    body="Arbatel Gown +3",
    hands="Arbatel bracers +3",
    legs="Arbatel pants +3",
	feet="Arbatel loafers +3",
    neck={ name="Argute Stole +2", augments={'Path: A',}},
    waist="Acuity Belt +1",
    left_ear="Regal Earring",
    right_ear="Malignance Earring",
    left_ring="Mujin Band",
	right_ring="Metamorph ring +1",
    back={ name="Lugh's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
	}
	
	
	sets.midcast.Helix.Resistant = {
	main="Akademos",
    sub="Elder's Grip +1",
    ammo="Pemphredo Tathlum",
    head={ name="Merlinic Hood", augments={'Mag. Acc.+24','Magic burst mdg.+10%','"Mag.Atk.Bns."+4',}},
    body="Merlinic Jubbah",
    hands={ name="Amalric Gages", augments={'INT+10','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    legs={ name="Merlinic Shalwar", augments={'Magic burst mdg.+10%','INT+7','Mag. Acc.+10',}},
    feet={ name="Merlinic Crackows", augments={'"Mag.Atk.Bns."+17','Magic burst dmg.+9%','INT+15',}},
    neck="Mizu. Kubikazari",
    waist="Hachirin-no-Obi",
    left_ear="Novio Earring",
    right_ear="Friomisi Earring",
    left_ring="Locus Ring",
    right_ring="Mujin Band",
    back={ name="Bookworm's Cape", augments={'INT+1','MND+3','Helix eff. dur. +19','"Regen" potency+8',}},
	}
	
	
		
	sets.midcast.Helix.Proc = {
	main="Akademos",
    sub="Elder's Grip +1",
    ammo="Pemphredo Tathlum",
    head={ name="Merlinic Hood", augments={'Mag. Acc.+24','Magic burst mdg.+10%','"Mag.Atk.Bns."+4',}},
    body="Merlinic Jubbah",
    hands={ name="Amalric Gages", augments={'INT+10','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    legs={ name="Merlinic Shalwar", augments={'Magic burst mdg.+10%','INT+7','Mag. Acc.+10',}},
    feet={ name="Merlinic Crackows", augments={'"Mag.Atk.Bns."+17','Magic burst dmg.+9%','INT+15',}},
    neck="Mizu. Kubikazari",
    waist="Hachirin-no-Obi",
    left_ear="Novio Earring",
    right_ear="Friomisi Earring",
    left_ring="Locus Ring",
    right_ring="Mujin Band",
    back={ name="Bookworm's Cape", augments={'INT+1','MND+3','Helix eff. dur. +19','"Regen" potency+8',}},
	}

	sets.midcast.Impact = {main="Oranyan",sub="Enki Strap",ammo="Pemphredo Tathlum",
		head=empty,neck="Erra Pendant",ear1="Regal Earring",ear2="Barkaro. Earring",
		body="Twilight Cloak",hands=gear.chironic_enfeeble_hands,ring1="Stikini Ring",ring2="Stikini Ring",
		back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Merlinic Shalwar",feet=gear.merlinic_nuke_feet}
		
    sets.midcast.Impact.OccultAcumen = set_combine(sets.midcast['Elemental Magic'].OccultAcumen, {head=empty,body="Twilight Cloak"})
		
    -- Sets to return to when not performing an action.

     -- Resting sets
    sets.resting = {main="Chatoyant Staff",sub="Irenic Strap +1",ammo="Homiliary",
		head="Befouled Crown",neck="Chrys. Torque",ear1="Etiolation Earring",ear2="Ethereal Earring",
		body="Amalric Doublet",hands=gear.merlinic_refresh_hands,ring1="Defending Ring",ring2="Dark Ring",
		back="Umbra Cape",waist="Fucho-no-obi",legs="Assid. Pants +1",feet=gear.chironic_refresh_feet}


    -- Idle sets (default idle set not needed since the other three are defined, but leaving for testing purposes)

    sets.idle = {    
	main="Daybreak",
    sub="Genmei Shield",
    head="Befouled Crown",
	ammo="Homiliary",
    neck="Loricate torque +1",
    left_ear="Etiolation Earring",
    right_ear="Lugalbanda Earring",
    body="Arbatel Gown +2",
    hands="Nyame Gauntlets",
    left_ring="Shadow Ring",
    right_ring="Defending Ring",
    back="Repulse Mantle",
    waist="Carrier's Sash",
    legs="Agwu's Slops",
    feet="Nyame Sollerets"
	}
	
	-- main="Daybreak",
    -- sub="Genmei Shield",
    -- ammo="Staunch Tathlum +1",
    -- head="Befouled Crown",
    -- body="Arbatel Gown +3",
    -- hands={ name="Nyame Gauntlets", augments={'Path: B',}},
    -- legs="Agwu's Slops",
    -- feet={ name="Nyame Sollerets", augments={'Path: B',}},
    -- neck={ name="Loricate torque +1 +1", augments={'Path: A',}},
    -- waist="Carrier's Sash",
    -- left_ear="Etiolation Earring",
    -- right_ear="Lugalbanda Earring",
    -- left_ring="Stikini Ring +1",
    -- right_ring="Stikini Ring +1",
    -- back="Solemnity Cape",

    sets.idle.PDT = {
	main="Malignance Pole",
	sub="Irenic Strap +1",
	ammo="Staunch Tathlum",
	head="Nyame Helm",
    neck="Loricate torque +1",
    left_ear="Etiolation Earring",
    right_ear="Lugalbanda Earring",
    body="Arbatel Gown +2",
    hands="Nyame Gauntlets",
    left_ring="Shadow Ring",
    right_ring="Defending Ring",
    back="Repulse Mantle",
    waist="Carrier's Sash",
    legs="Nyame Flanchard",
    feet="Nyame Sollerets"
	}
	
	-- main="Malignance Pole",
    -- sub="Irenic Strap +1",
    -- ammo="Staunch Tathlum +1",
    -- head={ name="Nyame Helm", augments={'Path: B',}},
    -- body="Arbatel Gown +3",
    -- hands={ name="Nyame Gauntlets", augments={'Path: B',}},
    -- legs={ name="Nyame Flanchard", augments={'Path: B',}},
    -- feet={ name="Nyame Sollerets", augments={'Path: B',}},
    -- neck={ name="Loricate Torque +1", augments={'Path: A',}},
    -- waist="Carrier's Sash",
    -- left_ear="Etiolation Earring",
    -- right_ear="Lugalbanda Earring",
    -- left_ring="Defending Ring",
    -- right_ring="Vocane Ring",
    -- back="Moonbeam Cape",
		
	sets.idle.Hippo = set_combine(sets.idle.PDT, {feet="Hippo. Socks +1"})

    sets.idle.Weak = {
	main="Malignance Pole",
	sub="Irenic Strap +1",
	ammo="Staunch Tathlum",
	head="Nyame Helm",
    neck="Loricate torque +1",
    left_ear="Etiolation Earring",
    right_ear="Lugalbanda Earring",
    body="Arbatel Gown +2",
    hands="Nyame Gauntlets",
    left_ring="Shadow Ring",
    right_ring="Defending Ring",
    back="Repulse Mantle",
    waist="Carrier's Sash",
    legs="Nyame Flanchard",
    feet="Nyame Sollerets"
	}
		
    sets.idle.TPEat = set_combine(sets.idle, {neck="Chrys. Torque"})

    -- Defense sets

    sets.defense.PDT = {main="Malignance Pole",sub="Umbra Strap",ammo="Staunch Tathlum",
        head="Gende. Caubeen +1",neck="Loricate torque +1 +1",ear1="Etiolation Earring",ear2="Ethereal Earring",
        body="Mallquis Saio +2",hands="Gende. Gages +1",ring1="Defending Ring",ring2="Dark Ring",
        back="Umbra Cape",waist="Flax Sash",legs="Hagondes Pants +1",feet="Battlecast Gaiters"}

    sets.defense.MDT = {main="Malignance Pole",sub="Umbra Strap",ammo="Staunch Tathlum",
        head="Gende. Caubeen +1",neck="Loricate torque +1 +1",ear1="Etiolation Earring",ear2="Ethereal Earring",
        body="Mallquis Saio +2",hands="Gende. Gages +1",ring1="Defending Ring",ring2="Dark Ring",
        back="Umbra Cape",waist="Flax Sash",legs="Hagondes Pants +1",feet="Battlecast Gaiters"}
		
    sets.defense.MEVA = {main="Oranyan",sub="Umbra Strap",ammo="Staunch Tathlum",
        head=gear.merlinic_nuke_head,neck="Warder's Charm +1",ear1="Etiolation Earring",ear2="Sanare Earring",
        body=gear.merlinic_nuke_body,hands="Gende. Gages +1",ring1="Vengeful Ring",ring2="Purity Ring",
        back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Merlinic Shalwar",feet=gear.merlinic_nuke_feet}
		
    sets.Kiting = {feet="Herald's Gaiters"}
    sets.latent_refresh = {waist="Fucho-no-obi"}
	sets.DayIdle = {}
	sets.NightIdle = {}

    -- Engaged sets

    -- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
    -- sets if more refined versions aren't defined.
    -- If you create a set with both offense and defense modes, the offense mode should be first.
    -- EG: sets.engaged.Dagger.Accuracy.Evasion

    -- Normal melee group
    sets.engaged = {main="Bolelabunga",sub="Genmei Shield",ammo="Homiliary",
        head="Befouled Crown",neck="Loricate torque +1 +1",ear1="Etiolation Earring",ear2="Ethereal Earring",
        body="Jhakri Robe +2",hands=gear.merlinic_refresh_hands,ring1="Defending Ring",ring2="Sheltered Ring",
        back="Umbra Cape",waist="Flax Sash",legs="Assid. Pants +1",feet=gear.chironic_refresh_feet}
		
	sets.engaged.PDT = {main="Malignance Pole", sub="Irenic Strap +1",ammo="Staunch Tathlum",
        head="Gende. Caubeen +1",neck="Loricate torque +1 +1",ear1="Etiolation Earring",ear2="Ethereal Earring",
        body="Vrikodara Jupon",hands="Gende. Gages +1",ring1="Defending Ring",ring2="Dark Ring",
        back="Umbra Cape",waist="Flax Sash",legs="Hagondes Pants +1",feet=gear.chironic_refresh_feet}

    -- Buff sets: Gear that needs to be worn to actively enhance a current player buff.
    sets.buff['Ebullience'] = {head="Arbatel Bonnet +2"}
    sets.buff['Rapture'] = {head="Arbatel Bonnet +2"}
    sets.buff['Perpetuance'] = {hands="Arbatel Bracers +2"}
    sets.buff['Immanence'] = {hands="Arbatel Bracers +2"}
    sets.buff['Penury'] = {legs="Arbatel Pants +2"}
    sets.buff['Parsimony'] = {legs="Arbatel Pants +2"}
    sets.buff['Celerity'] = {feet="Peda. Loafers +1"}
    sets.buff['Alacrity'] = {feet="Peda. Loafers +1"}
    sets.buff['Klimaform'] = {feet="Arbatel Loafers +2"}
	
	sets.HPDown = {head="Pixie Hairpin +1",ear1="Mendicant's Earring",ear2="Evans Earring",
		body="Zendik Robe",hands="Hieros Mittens",ring1="Mephitas's Ring +1",ring2="Mephitas's Ring",
		back="Swith Cape +1",waist="Flax Sash",legs="Shedir Seraweels",feet=""}
	
	sets.buff.Doom = set_combine(sets.buff.Doom, {})
	sets.buff['Light Arts'] = {} --legs="Academic's Pants +3"
	sets.buff['Dark Arts'] = {} --body="Academic's Gown +3"

    sets.buff.FullSublimation = {}
    sets.buff.PDTSublimation = {}
	
	-- Weapons sets
	sets.weapons.Akademos = {main="Akademos",sub="Elder's Grip +1"} -- Niobid Strap
	sets.weapons.Khatvanga = {main="Khatvanga",sub="Bloodrain Strap"}
end

-- Select default macro book on initial load or subjob change.
-- Default macro set/book
function select_default_macro_book()
	if player.sub_job == 'RDM' then
		set_macro_page(3, 5)
	elseif player.sub_job == 'BLM' then
		set_macro_page(3, 5)
	elseif player.sub_job == 'WHM' then
		set_macro_page(3, 5)
	else
		set_macro_page(3, 5)
	end
end

-- function user_self_command(commandArgs, eventArgs)
	-- if commandArgs[1] == 'buff' then
				-- send_command('input /ja "Light Arts" <me>; wait 2; input /ja "accession" <me>; wait 2; input /ja "perpetuance" <me>; wait 2; input /ma "regen V" <me>; wait 5; input /ja "accession" <me>; wait 2; input /ja "perpetuance" <me>; wait 2; input /ma "phalanx" <me>; wait 5; input /ja accession <me>; wait 2; input /ma "aquaveil" <me>')
				-- add_to_chat(158,'AoE Regen Phalanx')
	-- elseif commandArgs[1] == 'rad' then
                -- send_command('input /echo waiting; wait 3.5; input //temps buy radialens')
                -- add_to_chat(158,'Radialens')
	-- elseif commandArgs[1] == 'bli' then
       -- send_command('input /ma "Blind" <bt>')
	   -- add_to_chat(158,'Blinding')
	-- elseif commandArgs[1] == 'ewz' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew z')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew1' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 1')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew2' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 2')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew3' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 3')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew4' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 4')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew5' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 5')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew6' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 6')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew7' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 7')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew8' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 8')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew9' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 9')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew10' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 10')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew11' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 11')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew12' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 12')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew13' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 13')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew14' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 14')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'ew15' then
	   -- send_command('input /echo waiting; wait 3.5; input //ew 15')
       -- add_to_chat(158,'Zoning')
	-- elseif commandArgs[1] == 'stop' then
				-- windower.ffxi.run(false)
				-- windower.ffxi.follow()
				-- add_to_chat(158,'Chillin')
	-- elseif commandArgs[1] == 'food' then
				-- send_command('input /item "Pear Crepe" <me>')
				-- add_to_chat(158,'Eating')
	-- elseif commandArgs[1] == 'fomor' then
				-- send_command('input /ja "accession" <me>; wait 2; input /ja "perpetuance" <me>; wait 2; input /ma "firestorm II" <me>')				
				-- add_to_chat(158,'AoE Firestorm')
	-- elseif commandArgs[1] == 'plouton' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "Addendum: Black" <me>; wait 2; input /ma "dia II" <bt>; wait 5; input /ma "klimaform" <me>')				
				-- add_to_chat(158,'AoE Regen Phalanx thunderstorm2')
	-- elseif commandArgs[1] == 'perf' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "Addendum: Black" <me>; wait 2; input /ma "dia II" <bt>; wait 5; input /ma "klimaform" <me>')				
				-- add_to_chat(158,'AoE Regen Phalanx thunderstorm2')
	-- elseif commandArgs[1] == 'r5p' then
				-- send_command('input /ja "Light Arts" <me>; wait 2; input /ja "accession" <me>; wait 2; input /ja "perpetuance" <me>; wait 2; input /ma "regen V" <me>; wait 5; input /ja "accession" <me>; wait 2; input /ja "perpetuance" <me>; wait 2; input /ma "phalanx" <me>; wait 5; input /ja accession <me>; wait 2; input /ma "aquaviel" <me>')				
				-- add_to_chat(158,'AoE Regen Phalanx')
	-- elseif commandArgs[1] == 'b1' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "luminohelix" <bt>; wait 5; input /ja "immanence" <me>; wait 1; input /ma "stone" <bt>; wait 4; input /ma "cryohelix II" <bt>')				
				-- add_to_chat(158,'blizz SC Helix')		
	-- elseif commandArgs[1] == 'b2' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "luminohelix" <bt>; wait 5; input /ja "immanence" <me>; wait 1; input /ma "stone" <bt>; wait 4; input /ma "blizzard V" <bt>')				
				-- add_to_chat(158,'blizz SC Tier5')
	-- elseif commandArgs[1] == 'w1' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "luminohelix" <bt>; wait 5; input /ja "immanence" <me>; wait 1; input /ma "stone" <bt>; wait 4; input /ma "Hydrohelix II" <bt>')				
				-- add_to_chat(158,'water SC Helix')
	-- elseif commandArgs[1] == 'w2' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "luminohelix" <bt>; wait 5; input /ja "immanence" <me>; wait 1; input /ma "stone" <bt>; wait 4; input /ma "water V" <bt>')				
				-- add_to_chat(158,'water SC Tier5')
	-- elseif commandArgs[1] == 'f1' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "fire" <bt>; wait 4; input /ja "immanence" <me>; wait 1; input /ma "thunder" <bt>; wait 4; input /ma "pyrohelix II" <bt>')				
				-- add_to_chat(158,'fire SC helix')
	-- elseif commandArgs[1] == 'f2' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "fire" <bt>; wait 4; input /ja "immanence" <me>; wait 1; input /ma "thunder" <bt>; wait 4; input /ma "fire V" <bt>')				
				-- add_to_chat(158,'fire SC tier5')
	-- elseif commandArgs[1] == 't1' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "blizzard" <bt>; wait 4; input /ja "immanence" <me>; wait 1; input /ma "water" <bt>; wait 4; input /ma "Ionohelix II" <bt>')				
				-- add_to_chat(158,'thun SC helix')
	-- elseif commandArgs[1] == 't2' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "blizzard" <bt>; wait 4; input /ja "immanence" <me>; wait 1; input /ma "water" <bt>; wait 4; input /ma "thunder V" <bt>')				
				-- add_to_chat(158,'thun SC tier5')
	-- elseif commandArgs[1] == 's1' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "aero" <bt>; wait 4; input /ja "immanence" <me>; wait 1; input /ma "noctohelix" <bt>; wait 5; input /ma "Geohelix II" <bt>')				
				-- add_to_chat(158,'stone SC helix')
	-- elseif commandArgs[1] == 's2' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "aero" <bt>; wait 4; input /ja "immanence" <me>; wait 1; input /ma "noctohelix" <bt>; wait 5; input /ma "stone V" <bt>')				
				-- add_to_chat(158,'stone SC tier5')
	-- elseif commandArgs[1] == 'a1' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "blizzard" <bt>; wait 4; input /ja "immanence" <me>; wait 1; input /ma "water" <bt>; wait 4; input /ma "anemohelix II" <bt>')				
				-- add_to_chat(158,'aero SC helix')
	-- elseif commandArgs[1] == 'a2' then
				-- send_command('input /ja "Dark Arts" <me>; wait 2; input /ja "immanence" <me>; wait 1; input /ma "blizzard" <bt>; wait 4; input /ja "immanence" <me>; wait 1; input /ma "water" <bt>; wait 4; input /ma "aero V" <bt>')				
				-- add_to_chat(158,'aero SC tier5')
	-- elseif commandArgs[1] == 'charm' then
				-- send_command('input /item "Charm Buffer" <me>')
				-- add_to_chat(158,'Charm buffer')
	-- elseif commandArgs[1] == 'wing1' then
				-- send_command('input /item "Lucid Wings I" <me>')
				-- add_to_chat(158,'Lucid Wings I')
	-- elseif commandArgs[1] == 'wing2' then
				-- send_command('input /item "Lucid Wings II" <me>')
				-- add_to_chat(158,'Lucid Wings II')
	-- elseif commandArgs[1] == 'wing3' then
				-- send_command('input /item "Daedalus wing" <me>')
				-- add_to_chat(158,'Daedalus wing')
	-- elseif commandArgs[1] == 'super' then
				-- send_command('input /item "Super Revitalizer" <me>')
				-- add_to_chat(158,'Super Revitalizer')
	-- elseif commandArgs[1] == 'doom' then
				-- send_command('input /item "Savior\'s Tonic" <me>')
				-- add_to_chat(158,'Savior tonic')
	-- elseif commandArgs[1] == 'pois' then
       -- send_command('input /item "Poison Buffer" <me>')
       -- add_to_chat(158,'Poison Buffer')
	-- elseif commandArgs[1] == 'amne' then
				-- send_command('input /item "Moneta\'s Tonic"  <me>')
				-- add_to_chat(158,'Monetas Tonic')
	-- elseif commandArgs[1] == 'petri' then
				-- send_command('input /item "Mirror\'s Tonic" <me>')
				-- add_to_chat(158,'Mirrors Tonic')
	-- elseif commandArgs[1] == 'pote' then
				-- send_command('input /item "Champion\'s Drink" <me>')
				-- add_to_chat(158,'Champions Drink')
	-- end
-- end