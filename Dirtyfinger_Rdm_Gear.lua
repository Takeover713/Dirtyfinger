function user_setup()
	-- Options: Override default values
    state.OffenseMode:options('Normal')
    state.HybridMode:options('Normal', 'PhysicalDef', 'MagicalDef')
	state.CastingMode:options('Normal', 'Resistant', 'Fodder', 'Proc')
    state.IdleMode:options('Normal', 'PDT', 'MDT', 'TPEat','DTHippo')
    state.PhysicalDefenseMode:options('PDT', 'NukeLock')
	state.MagicalDefenseMode:options('MDT')
	state.ResistDefenseMode:options('MEVA')
	state.Weapons:options('None','Sequence','Almace','DualWeapons','DualClubs','DualAlmace')
	
	gear.obi_cure_back = "Tempered Cape +1"
	gear.obi_cure_waist = "Witful Belt"

	gear.obi_low_nuke_back = "Toro Cape"
	gear.obi_low_nuke_waist = "Sekhmet Corset"

	gear.obi_high_nuke_back = "Toro Cape"
	gear.obi_high_nuke_waist = "Refoccilation Stone"
	
	buff_spell_lists = {
	Auto = {
		{Name='Refresh III',	Buff='Refresh',		SpellID=894,	When='Always'},
		{Name='Haste II',		Buff='Haste',		SpellID=511,	When='Always'},
		{Name='Aurorastorm',	Buff='Aurorastorm',	SpellID=119,	When='Idle'},
	},
	
	Default = {
		{Name='Refresh III',	Buff='Refresh',		SpellID=894,	Reapply=false},
		{Name='Haste II',		Buff='Haste',		SpellID=511,	Reapply=false},
		{Name='Stoneskin',		Buff='Stoneskin',	SpellID=54,		Reapply=false},
		{Name='Shell V',		Buff='Shell',		SpellID=52,		Reapply=false},
		{Name='Protect V',		Buff='Protect',		SpellID=47,		Reapply=false},
		{Name='Blink',			Buff='Blink',		SpellID=53,		Reapply=false},
		{Name='Aquaveil',		Buff='Aquaveil',	SpellID=55,		Reapply=false},
	},

	MageBuff = {
		{Name='Refresh III',	Buff='Refresh',			SpellID=894,	Reapply=false},
		{Name='Haste II',		Buff='Haste',			SpellID=511,	Reapply=false},
		{Name='Aquaveil',		Buff='Aquaveil',		SpellID=55,		Reapply=false},
		{Name='Phalanx',		Buff='Phalanx',			SpellID=106,	Reapply=false},
		{Name='Stoneskin',		Buff='Stoneskin',		SpellID=54,		Reapply=false},
		{Name='Blink',			Buff='Blink',			SpellID=53,		Reapply=false},
		{Name='Gain-INT',		Buff='INT Boost',		SpellID=490,	Reapply=false},
		{Name='Shell V',		Buff='Shell',			SpellID=52,		Reapply=false},
		{Name='Protect V',		Buff='Protect',			SpellID=47,		Reapply=false},
	},
	
	MeleeBuff = {
		{Name='Refresh III',	Buff='Refresh',			SpellID=894,	Reapply=false},
		{Name='Haste II',		Buff='Haste',			SpellID=511,	Reapply=false},
		{Name='Regen II',		Buff='Regen',			SpellID=110,	Reapply=false},
		{Name='Aquaveil',		Buff='Aquaveil',		SpellID=55,		Reapply=false},
		{Name='Phalanx',		Buff='Phalanx',			SpellID=106,	Reapply=false},
		{Name='Stoneskin',		Buff='Stoneskin',		SpellID=54,		Reapply=false},
		{Name='Blink',			Buff='Blink',			SpellID=53,		Reapply=false},
		{Name='Gain-INT',		Buff='INT Boost',		SpellID=490,	Reapply=false},
		{Name='Shell V',		Buff='Shell',			SpellID=52,		Reapply=false},
		{Name='Protect V',		Buff='Protect',			SpellID=47,		Reapply=false},
		{Name='Shock Spikes',	Buff='Shock Spikes',	SpellID=251,	Reapply=false},
		{Name='Enthunder II',	Buff='Enthunder II',	SpellID=316,	Reapply=false},
		{Name='Temper II',		Buff='Multi Strikes',	SpellID=895,	Reapply=false},
		{Name='Barfire',		Buff='Barfire',			SpellID=60,		Reapply=false},
		{Name='Barparalyze',	Buff='Barparalyze',		SpellID=74,		Reapply=false},
	},
}

		-- Additional local binds
	send_command('bind ^` gs c cycle ElementalMode')
	send_command('bind @` gs c cycle MagicBurstMode')
	send_command('bind ^@!` input /ja "Accession" <me>')
	send_command('bind ^backspace input /ja "Saboteur" <me>')
	send_command('bind !backspace input /ja "Spontaneity" <t>')
	send_command('bind @backspace input /ja "Composure" <me>')
	send_command('bind @f8 gs c toggle AutoNukeMode')
	send_command('bind != input /ja "Penury" <me>')
	send_command('bind @= input /ja "Parsimony" <me>')
	send_command('bind ^delete input /ja "Dark Arts" <me>')
	send_command('bind !delete input /ja "Addendum: Black" <me>')
	send_command('bind @delete input /ja "Manifestation" <me>')
	send_command('bind ^\\\\ input /ma "Protect V" <t>')
	send_command('bind @\\\\ input /ma "Shell V" <t>')
	send_command('bind !\\\\ input /ma "Reraise" <me>')
	send_command('bind @f10 gs c cycle RecoverMode')
	send_command('bind !d send @all gs c buff')
	send_command('bind !q send @brd //hordelullaby2 <bt>')
	send_command('bind !a sat alltarget')
	send_command('bind ^d send rafleshia gs c oboss')
	send_command('bind !s send @whm sacrosanctity')
	send_command('bind !f send @others gs c attackbt')
	send_command('bind !b gs c buffup')
	send_command('bind !t send @run gs c toggle Autotankmode')
	send_command('bind !/ send @run //vivaciouspulse')
	send_command('bind !pause gs c toggle AutoBuffMode')

	
	select_default_macro_book()
end

function init_gear_sets()
	--------------------------------------
	-- Start defining the sets
	--------------------------------------
	
	-- Precast Sets
	
	-- Precast sets to enhance JAs
	sets.precast.JA['Chainspell'] = {body="Viti. Tabard +1"}
	

	-- Waltz set (chr and vit)
	sets.precast.Waltz = {}
		
	-- Don't need any special gear for Healing Waltz.
	sets.precast.Waltz['Healing Waltz'] = {}

	-- Fast cast sets for spells
	
	sets.precast.FC = {ammo="Impatiens",
		head="Atrophy Chapeau +1",neck="Voltsurge Torque",ear1="Loquac. Earring",ear2="Enchntr. Earring +1",
		body="Viliation Tabard +1",hands="Gende. Gages +1",ring1="Kishar Ring",ring2="Lebeche Ring",
		back="Swith Cape +1",waist="Witful Belt",legs="Gyve Trousers",feet="Merlinic Crackows"}
		
	sets.precast.FC.Impact = set_combine(sets.precast.FC, {head=empty,body="Twilight Cloak"})
       
	-- Weaponskill sets
	-- Default set for any weaponskill that isn't any more specifically defined
	sets.precast.WS = {}
	
	-- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.
	sets.precast.WS['Requiescat'] = set_combine(sets.precast.WS, {})
	
	sets.precast.WS['Chant Du Cygne'] = set_combine(sets.precast.WS, {})

	sets.precast.WS['Savage Blade'] = {}
		
	sets.precast.WS['Sanguine Blade'] = {}

	
	-- Midcast Sets

	sets.TreasureHunter = set_combine(sets.TreasureHunter, {feet=gear.chironic_treasure_feet})
	
	-- Gear that converts elemental damage done to recover MP.	
	sets.RecoverMP = {body="Seidr Cotehardie"}
	
	-- Gear for Magic Burst mode.
    sets.MagicBurst = {head="Ea Hat",neck="Mizu. Kubikazari",body="Ea Houppelande",hands="Amalric Gages +1",ring1="Mujin Band",legs="Ea Slops",feet="Jhakri Pigaches +2"}
	sets.RecoverBurst = {head="Ea Hat",neck="Mizu. Kubikazari",body="Seidr Cotehardie",hands="Amalric Gages +1",ring1="Mujin Band",legs="Ea Slops",feet="Jhakri Pigaches +2"}
	
	-- Gear for specific elemental nukes.
	sets.element.Wind = {main="Marin Staff +1"}
	sets.element.Ice = {main="Ngqoqwanb"}
	sets.element.Earth = {neck="Quanpur Necklace"}

	sets.midcast.FastRecast = {main="Emissary",sub="Sors Shield",ammo="Hasty Pinion +1",
		head="Atrophy Chapeau +1",neck="Voltsurge Torque",ear1="Loquac. Earring",ear2="Enchntr. Earring +1",
		body="Viliation Tabard +1",hands="Gende. Gages +1",ring1="Kishar Ring",ring2="Lebeche Ring",
		back="Swith Cape +1",waist="Witful Belt",legs="Gyve Trousers",feet="Merlinic Crackows"}
		
--body="Kaykaus Bliaut"
    sets.midcast.Cure = {main="Bolelabunga",
    sub="Sors Shield",
    ammo="Leisure Musk +1",
    head={ name="Vanya Hood", augments={'MP+50','"Cure" potency +7%','Enmity-6',}},
    body="Gende. Bilaut +1",
    hands="Kaykaus Cuffs",
    legs="Atrophy Tights +1",
    feet={ name="Vanya Clogs", augments={'MP+50','"Cure" potency +7%','Enmity-6',}},
    neck="Lasaia Pendant",
    waist="Bishop's Sash",
    left_ear="Mendi. Earring",
    right_ear="Novia Earring",
    left_ring="Kuchekula Ring",
    right_ring="Haoma's Ring",
    back="Tempered Cape +1",}
		
    sets.midcast.LightWeatherCure = {main="Chatoyant Staff",sub="Curatio Grip",ammo="Hasty Pinion +1",
        head="Gende. Caubeen +1",neck="Incanter's Torque",ear1="Roundel Earring",ear2="Mendi. Earring",
        body="Gende. Bilaut +1",hands="Kaykaus Cuffs",ring1="Haoma's Ring",ring2="Sirona's Ring",
        back="Twilight Cape",waist="Hachirin-no-Obi",legs="Carmine Cuisses +1",feet="Kaykaus Boots"}
		
		--Cureset for if it's not light weather but is light day.
    sets.midcast.LightDayCure = {main="Serenity",sub="Curatio Grip",ammo="Hasty Pinion +1",
        head="Gende. Caubeen +1",neck="Incanter's Torque",ear1="Roundel Earring",ear2="Mendi. Earring",
        body="Gende. Bilaut +1",hands="Kaykaus Cuffs",ring1="Haoma's Ring",ring2="Sirona's Ring",
        back="Twilight Cape",waist="Hachirin-no-Obi",legs="Carmine Cuisses +1",feet="Kaykaus Boots"}
		
	sets.midcast.Cursna =  set_combine(sets.midcast.Cure, {neck="Debilis Medallion",hands="Hieros Mittens",
		ring1="Haoma's Ring",ring2="Haoma's Ring",waist="Witful Belt",feet="Vanya Clogs"})
		
	sets.midcast.StatusRemoval = set_combine(sets.midcast.FastRecast, {main="Oranyan",sub="Clemency Grip"})
		
	sets.midcast.Curaga = sets.midcast.Cure
	sets.Self_Healing = {neck="Phalaina Locket",ear1="Etiolation Earring",hands="Buremte Gloves",ring2="Kunaji Ring",waist="Gishdubar Sash"}
	sets.Cure_Received = {neck="Phalaina Locket",hands="Buremte Gloves",ring2="Kunaji Ring",waist="Gishdubar Sash"}
	sets.Self_Refresh = {back="Grapevine Cape",waist="Gishdubar Sash"}

	--Sucellos's Cape
	sets.midcast['Enhancing Magic'] = {main="Emissary",
	sub="Ammurapi Shield",
    head="Befouled crown",
    neck="Melic Torque",
    ear1="Andoaa Earring",
	ear2="Augmenting Earring",
    body="Viti. Tabard +1",
    hands="Viti. Gloves +1",
	left_ring="Stikini Ring",
	right_ring="Stikini Ring",
    back="Merciful Cape",
    waist="Olympus Sash",
    legs="Atrophy Tights +1",
    feet="Leth. Houseaux +1",}

	--Atrophy Gloves are better than Lethargy for me despite the set bonus for duration on others.		
	sets.buff.ComposureOther = {head="Leth. Chappel +1",
		body="Lethargy Sayon +1",
		hands="Atrophy Gloves +1",
		legs="Leth. Fuseau +1",
		feet="Leth. Houseaux +1"}
		
	--Red Mage enhancing sets are handled in a different way from most, layered on due to the way Composure works
	--Don't set combine a full set with these spells, they should layer on Enhancing Set > Composure (If Applicable) > Spell
	sets.midcast.Refresh = {head="Amalric Coif +1",body="Atrophy Tabard +1",hands="Atrophy Gloves +1",legs="Leth. Fuseau +1"}
	sets.midcast.Aquaveil = {head="Amalric Coif +1",hands="Regal Cuffs",waist="Emphatikos Rope",legs="Shedir Seraweels"}
	sets.midcast.BarElement = {legs="Shedir Seraweels"}
	sets.midcast.Stoneskin = {neck="Nodens Gorget",ear2="Earthcry Earring",waist="Siegel Sash",legs="Shedir Seraweels"}
	sets.midcast.Protect = {ring2="Sheltered Ring"}
	sets.midcast.Shell = {ring2="Sheltered Ring"}
	
	sets.midcast['Enfeebling Magic'] = {main="Grioavolr",
		sub="Mephitis Grip",
		ammo="Regal Gem",
		head="Viiation Chapeau +1",
		neck="Erra Pendant",
		ear1="Regal Earring",
		ear2="Digni. Earring",
		body="Atrophy Tabard +1",
		hands="Leth. Gantherots +1",
		ring1="Kishar Ring",
		ring2="Stikini Ring",
		back="Altruistic Cape",
		waist="Luminary Sash",
		legs="Chironic Hose",
		feet="Vitiation Boots +1"}
		
	sets.midcast['Enfeebling Magic'].Resistant = {main="Grioavolr",
		sub="Mephitis Grip",
		ammo="Regal Gem",
		head="Viiation Chapeau +1",
		neck="Erra Pendant",
		ear1="Regal Earring",
		ear2="Digni. Earring",
		body="Atrophy Tabard +1",
		hands="Leth. Gantherots +1",
		ring1="Kishar Ring",
		ring2="Stikini Ring",
		back="Altruistic Cape",
		waist="Luminary Sash",
		legs="Chironic Hose",
		feet="Vitiation Boots +1"}
		
    sets.midcast.ElementalEnfeeble = set_combine(sets.midcast['Enfeebling Magic'], {}) --head="Amalric Coif +1",waist="Acuity Belt +1"
    sets.midcast.ElementalEnfeeble.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {}) -- head="Amalric Coif +1",waist="Acuity Belt +1"
	
	sets.midcast.IntEnfeebles = set_combine(sets.midcast['Enfeebling Magic'], {}) --head="Amalric Coif +1",waist="Acuity Belt +1"
	sets.midcast.IntEnfeebles.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {}) --head="Amalric Coif +1",hands="Jhakri Cuffs +2",waist="Acuity Belt +1"

	sets.midcast.MndEnfeebles = set_combine(sets.midcast['Enfeebling Magic'], {})
	sets.midcast.MndEnfeebles.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})
	
	sets.midcast['Distract III'] = set_combine(sets.midcast.MndEnfeebles, {}) -- neck="Incanter's Torque",hands="Leth. Gantherots +1",ring1="Stikini Ring"
	sets.midcast['Distract III'].Resistant = set_combine(sets.midcast.MndEnfeebles.Resistant, {}) --hands=gear.chironic_enfeeble_hands
	sets.midcast['Frazzle III'] = set_combine(sets.midcast.MndEnfeebles, {}) --neck="Incanter's Torque",hands="Leth. Gantherots +1",ring1="Stikini Ring"
	sets.midcast['Frazzle III'].Resistant = set_combine(sets.midcast.MndEnfeebles.Resistant, {}) --hands=gear.chironic_enfeeble_hands
	
	sets.midcast.Silence = set_combine(sets.midcast['Enfeebling Magic'], {body="Atrophy Tabard +1"})
	sets.midcast.Silence.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})	
	
	sets.midcast['Divine Magic'] = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})

	sets.midcast.Dia = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast.Diaga = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast['Dia II'] = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast['Dia III'] = set_combine(sets.midcast['Enfeebling Magic'], {head="Viti. Chapeau +1",waist="Chaac Belt"})
	
	sets.midcast.Bio = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast['Bio II'] = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast['Bio III'] = set_combine(sets.midcast['Enfeebling Magic'], {head="Viti. Chapeau +1",waist="Chaac Belt"})

	sets.midcast['Slow II'] = set_combine(sets.midcast['Enfeebling Magic'], {head="Viti. Chapeau +1"})
	sets.midcast['Slow II'].Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {head="Viti. Chapeau +1"})
	
    sets.midcast['Elemental Magic'] = {}
		
    sets.midcast['Elemental Magic'].Resistant = {}
		
    sets.midcast['Elemental Magic'].Fodder = {}

    sets.midcast['Elemental Magic'].Proc = {}
		
	sets.midcast['Elemental Magic'].HighTierNuke = set_combine(sets.midcast['Elemental Magic'], {}) -- sub="Niobid Strap",ammo="Pemphredo Tathlum",ear1="Regal Earring"
	sets.midcast['Elemental Magic'].HighTierNuke.Resistant = set_combine(sets.midcast['Elemental Magic'].Resistant, {}) --ear1="Regal Earring"
	sets.midcast['Elemental Magic'].HighTierNuke.Fodder = set_combine(sets.midcast['Elemental Magic'].Fodder, {}) --sub="Alber Strap",ammo="Pemphredo Tathlum",ear1="Regal Earring"
		
	sets.midcast.Impact = {main="Oranyan",sub="Enki Strap",ammo="Regal Gem",
		head=empty,neck="Erra Pendant",ear1="Regal Earring",ear2="Digni. Earring",
		body="Twilight Cloak",hands="Leth. Gantherots +1",ring1="Stikini Ring",ring2="Stikini Ring",
		back="Sucellos's Cape",waist="Luminary Sash",legs="Merlinic Shalwar",feet=gear.merlinic_nuke_feet}

	sets.midcast['Dark Magic'] = {main="Grioavolr",
    sub="Enki Strap",
	ammo="Regal Gem",
    head="Merlinic Hood",
    body="Merlinic Jubbah",
    hands={ name="Amalric Gages", augments={'INT+10','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    legs="Merlinic Shalwar",
    feet={ name="Merlinic Crackows", augments={'Mag. Acc.+23 "Mag.Atk.Bns."+23','"Occult Acumen"+6','"Mag.Atk.Bns."+10',}},
    neck="Erra Pendant",
    waist="Hachirin-no-Obi",
    left_ear="Gwati Earring",
    right_ear="Dignitary's Earring",
    left_ring="Stikini Ring",
    right_ring="Stikini Ring",
    back="Merciful Cape",}
		
		--main="Rubicundity",sub="Ammurapi Shield",ammo="Regal Gem",
		--head="Amalric Coif +1",neck="Incanter's Torque",ear1="Regal Earring",ear2="Digni. Earring",
		--body="Atrophy Tabard +3",hands="Leth. Gantherots +1",ring1="Stikini Ring",ring2="Stikini Ring",
		--back="Sucellos's Cape",waist="Luminary Sash",legs="Psycloth Lappas",feet=gear.merlinic_nuke_feet

    sets.midcast.Drain = {main="Rubicundity",sub="Ammurapi Shield",ammo="Regal Gem",
        head="Pixie Hairpin +1",neck="Incanter's Torque",ear1="Regal Earring",ear2="Digni. Earring",
        body=gear.merlinic_nuke_body,hands=gear.chironic_enfeeble_hands,ring1="Evanescence Ring",ring2="Archon Ring",
        back=gear.nuke_jse_back,waist="Fucho-no-obi",legs="Chironic Hose",feet=gear.chironic_nuke_feet}

	sets.midcast.Aspir = sets.midcast.Drain
		
	sets.midcast.Stun = {main="Grioavolr",
    sub="Enki Strap",
	ammo="Regal Gem",
    head="Merlinic Hood",
    body="Merlinic Jubbah",
    hands={ name="Amalric Gages", augments={'INT+10','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    legs="Merlinic Shalwar",
    feet={ name="Merlinic Crackows", augments={'Mag. Acc.+23 "Mag.Atk.Bns."+23','"Occult Acumen"+6','"Mag.Atk.Bns."+10',}},
    neck="Erra Pendant",
    waist="Hachirin-no-Obi",
    left_ear="Gwati Earring",
    right_ear="Dignitary's Earring",
    left_ring="Stikini Ring",
    right_ring="Stikini Ring",
    back="Merciful Cape",}
		
	sets.midcast.Stun.Resistant = {main="Grioavolr",
    sub="Mephitis Grip",
	ammo="Pemphredo Tathlum",
    head="Merlinic Hood",
    body="Merlinic Jubbah",
    hands={ name="Amalric Gages", augments={'INT+10','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    legs="Merlinic Shalwar",
    feet={ name="Merlinic Crackows", augments={'Mag. Acc.+23 "Mag.Atk.Bns."+23','"Occult Acumen"+6','"Mag.Atk.Bns."+10',}},
    neck="Erra Pendant",
    waist="Hachirin-no-Obi",
    left_ear="Gwati Earring",
    right_ear="Dignitary's Earring",
    left_ring="Stikini Ring",
    right_ring="Stikini Ring",
    back="Merciful Cape",}

	-- Sets for special buff conditions on spells.
		
	sets.buff.Saboteur = {hands="Leth. Gantherots +1"}
	
	sets.HPDown = {head="Pixie Hairpin +1",ear1="Mendicant's Earring",ear2="Evans Earring",
		body="Jhakri Robe +2",hands="Jhakri Cuffs +2",ring1="Mephitas's Ring +1",ring2="Mephitas's Ring",
		back="Swith Cape +1",legs="Shedir Seraweels",feet="Jhakri Pigaches +2"}
	
	sets.buff.Doom = set_combine(sets.buff.Doom, {})

	-- Sets to return to when not performing an action.
	
	-- Resting sets
	sets.resting = {main="Terra's Staff",
    ammo="Staunch Tathlum",
    head={ name="Viti. Chapeau +1", augments={'Enhances "Dia III" effect','Enhances "Slow II" effect',}},
    body="Lethargy Sayon +1",
    hands="Shrieker's Cuffs",
    legs={ name="Viti. Tights +1", augments={'Enhances "Bio III" effect','Enhances "Blind II" effect',}},
    feet="Umbani Boots",
    neck="Loricate Torque",
    waist="Fucho-no-Obi",
    left_ear="Etiolation Earring",
    right_ear="Hearty Earring",
    left_ring="Defending Ring",
    right_ring="Shadow Ring",
    back="Repulse Mantle",}
	

	-- Idle sets
	sets.idle = {    main="Terra's Staff",
    ammo="Staunch Tathlum",
    head={ name="Viti. Chapeau +1", augments={'Enhances "Dia III" effect','Enhances "Slow II" effect',}},
    body="Lethargy Sayon +1",
    hands="Shrieker's Cuffs",
    legs={ name="Viti. Tights +1", augments={'Enhances "Bio III" effect','Enhances "Blind II" effect',}},
    feet="Umbani Boots",
    neck="Loricate Torque",
    waist="Fucho-no-Obi",
    left_ear="Etiolation Earring",
    right_ear="Hearty Earring",
    left_ring="Defending Ring",
    right_ring="Shadow Ring",
    back="Repulse Mantle",
}
		
	sets.idle.PDT = {    main="Terra's Staff",
    ammo="Staunch Tathlum",
    head={ name="Viti. Chapeau +1", augments={'Enhances "Dia III" effect','Enhances "Slow II" effect',}},
    body="Lethargy Sayon +1",
    hands="Shrieker's Cuffs",
    legs={ name="Viti. Tights +1", augments={'Enhances "Bio III" effect','Enhances "Blind II" effect',}},
    feet="Umbani Boots",
    neck="Loricate Torque",
    waist="Fucho-no-Obi",
    left_ear="Etiolation Earring",
    right_ear="Hearty Earring",
    left_ring="Defending Ring",
    right_ring="Shadow Ring",
    back="Repulse Mantle",
}
		
	sets.idle.MDT = {main="Terra's Staff",
    ammo="Staunch Tathlum",
    head={ name="Viti. Chapeau +1", augments={'Enhances "Dia III" effect','Enhances "Slow II" effect',}},
    body="Lethargy Sayon +1",
    hands="Shrieker's Cuffs",
    legs={ name="Viti. Tights +1", augments={'Enhances "Bio III" effect','Enhances "Blind II" effect',}},
    feet="Umbani Boots",
    neck="Loricate Torque",
    waist="Fucho-no-Obi",
    left_ear="Etiolation Earring",
    right_ear="Hearty Earring",
    left_ring="Defending Ring",
    right_ring="Shadow Ring",
    back="Repulse Mantle",}
		
	sets.idle.Weak = {main="Terra's Staff",
    ammo="Staunch Tathlum",
    head={ name="Viti. Chapeau +1", augments={'Enhances "Dia III" effect','Enhances "Slow II" effect',}},
    body="Lethargy Sayon +1",
    hands="Shrieker's Cuffs",
    legs={ name="Viti. Tights +1", augments={'Enhances "Bio III" effect','Enhances "Blind II" effect',}},
    feet="Umbani Boots",
    neck="Loricate Torque",
    waist="Fucho-no-Obi",
    left_ear="Etiolation Earring",
    right_ear="Hearty Earring",
    left_ring="Defending Ring",
    right_ring="Shadow Ring",
    back="Repulse Mantle",}
	
	sets.idle.DTHippo = set_combine(sets.idle.PDT, {back="Umbra Cape",legs="Carmine Cuisses +1",feet="Hippo. Socks +1"})
	
	-- Defense sets
	sets.defense.PDT = {main="Terra's Staff",
    ammo="Staunch Tathlum",
    head={ name="Viti. Chapeau +1", augments={'Enhances "Dia III" effect','Enhances "Slow II" effect',}},
    body="Lethargy Sayon +1",
    hands="Shrieker's Cuffs",
    legs={ name="Viti. Tights +1", augments={'Enhances "Bio III" effect','Enhances "Blind II" effect',}},
    feet="Umbani Boots",
    neck="Loricate Torque",
    waist="Fucho-no-Obi",
    left_ear="Etiolation Earring",
    right_ear="Hearty Earring",
    left_ring="Defending Ring",
    right_ring="Shadow Ring",
    back="Repulse Mantle",}

	sets.defense.NukeLock = sets.midcast['Elemental Magic']
		
	sets.defense.MDT = {main="Terra's Staff",
    ammo="Staunch Tathlum",
    head={ name="Viti. Chapeau +1", augments={'Enhances "Dia III" effect','Enhances "Slow II" effect',}},
    body="Lethargy Sayon +1",
    hands="Shrieker's Cuffs",
    legs={ name="Viti. Tights +1", augments={'Enhances "Bio III" effect','Enhances "Blind II" effect',}},
    feet="Umbani Boots",
    neck="Loricate Torque",
    waist="Fucho-no-Obi",
    left_ear="Etiolation Earring",
    right_ear="Hearty Earring",
    left_ring="Defending Ring",
    right_ring="Shadow Ring",
    back="Repulse Mantle",}
		
    sets.defense.MEVA = {main="Terra's Staff",
    ammo="Staunch Tathlum",
    head={ name="Viti. Chapeau +1", augments={'Enhances "Dia III" effect','Enhances "Slow II" effect',}},
    body="Lethargy Sayon +1",
    hands="Shrieker's Cuffs",
    legs={ name="Viti. Tights +1", augments={'Enhances "Bio III" effect','Enhances "Blind II" effect',}},
    feet="Umbani Boots",
    neck="Loricate Torque",
    waist="Fucho-no-Obi",
    left_ear="Etiolation Earring",
    right_ear="Hearty Earring",
    left_ring="Defending Ring",
    right_ring="Shadow Ring",
    back="Repulse Mantle",}
		
	sets.idle.TPEat = set_combine(sets.idle, {neck="Chrys. Torque"})

	sets.Kiting = {legs="Carmine Cuisses +1"}
	sets.latent_refresh = {waist="Fucho-no-obi"}
	sets.DayIdle = {}
	sets.NightIdle = {}
	
	-- Weapons sets
	sets.weapons.Sequence = {main="Sequence",sub="Ammurapi Shield"}
	sets.weapons.Almace = {main="Almace",sub="Ammurapi Shield"}
	sets.weapons.DualWeapons = {main="Sequence",sub="Almace"}
	sets.weapons.DualClubs = {main="Nehushtan",sub="Nehushtan"}
	sets.weapons.DualAlmace = {main="Almace",sub="Sequence"}

	-- Engaged sets

	-- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
	-- sets if more refined versions aren't defined.
	-- If you create a set with both offense and defense modes, the offense mode should be first.
	-- EG: sets.engaged.Dagger.Accuracy.Evasion
	
	-- Normal melee group
--	sets.engaged = {ammo="Ginsen",
--		head="Aya. Zucchetto +2",neck="Asperity Necklace",ear1="Cessance Earring",ear2="Brutal Earring",
--		body="Ayanmo Corazza +2",hands="Aya. Manopolas +2",ring1="Petrov Ring",ring2="Ilabrat Ring",
--		back="Bleating Mantle",waist="Windbuffet Belt +1",legs="Carmine Cuisses +1",feet="Carmine Greaves +1"}

	sets.engaged = {}

	sets.engaged.DW = {}
		
	sets.engaged.PhysicalDef = {}
		
	sets.engaged.MagicalDef = {}
	
end

-- Select default macro book on initial load or subjob change.
-- Default macro set/book
function select_default_macro_book()
	if player.sub_job == 'DNC' then
		set_macro_page(3, 8)
	elseif player.sub_job == 'NIN' then
		set_macro_page(3, 8)
	elseif player.sub_job == 'BLM' then
		set_macro_page(3, 8)
	else
		set_macro_page(3, 8)
	end
end

function user_job_self_command(commandArgs, eventArgs)
	if commandArgs[1]:lower() == 'buffup' then
		
		if check_arts() then return end
		
		if buffactive.Composure and buffactive.Refresh and buffactive.Haste and buffactive.Regen and buffactive.Aquaveil and buffactive.Phalanx and buffactive.Stoneskin and buffactive.Blink and buffactive['INT Boost'] and buffactive.Shell and buffactive.Protect and buffactive['Shock Spikes'] and buffactive['Enthunder II'] and buffactive['Multi Strikes'] and buffactive.Barfire and buffactive.Barparalyze then
			buffup = false
			add_to_chat(217, 'All buffs are currently up!')
			return
		elseif not (player.status == 'Idle' or player.status == 'Engaged') then
			buffup = false
			return
		end
		
		buffup = true
		local spell_recasts = windower.ffxi.get_spell_recasts()

		if not buffactive.Composure then
			local abil_recasts = windower.ffxi.get_ability_recasts()
			if abil_recasts[50] < latency then
				windower.chat.input('/ja "Composure" <me>')
			else
				buffup = false
				add_to_chat(123,'Abort: Composure not ready.')
			end
			return
		elseif not buffactive.Refresh and spell_recasts[894] < spell_latency then
			windower.chat.input('/ma "Refresh III" <me>')
		elseif not buffactive.Haste and spell_recasts[511] < spell_latency then
			windower.chat.input('/ma "Haste II" <me>')
		elseif not buffactive.Regen and spell_recasts[110] < spell_latency then
			windower.chat.input('/ma "Regen II" <me>')
		elseif not buffactive.Aquaveil and spell_recasts[55] < spell_latency then
			windower.chat.input('/ma "Aquaveil" <me>')
		elseif not buffactive.Phalanx and spell_recasts[106] < spell_latency then
			windower.chat.input('/ma "Phalanx" <me>')
		elseif not buffactive.Stoneskin and spell_recasts[54] < spell_latency then
			windower.chat.input('/ma "Stoneskin" <me>')
		elseif not buffactive.Blink and spell_recasts[53] < spell_latency then
			windower.chat.input('/ma "Blink" <me>')
		elseif not buffactive['INT Boost'] and spell_recasts[490] < spell_latency then
			windower.chat.input('/ma "Gain-INT" <me>')
		elseif not buffactive.Shell and spell_recasts[52] < spell_latency then
			windower.chat.input('/ma "Shell V" <me>')
		elseif not buffactive.Protect and spell_recasts[47] < spell_latency then
			windower.chat.input('/ma "Protect V" <me>')
		elseif not buffactive['Shock Spikes'] and spell_recasts[251] < spell_latency then
			windower.chat.input('/ma "Shock Spikes" <me>')
		elseif not buffactive['Enthunder II'] and spell_recasts[316] < spell_latency then
			windower.chat.input('/ma "Enthunder II" <me>')
		elseif not buffactive['Multi Strikes'] and spell_recasts[895] < spell_latency then
			windower.chat.input('/ma "Temper II" <me>')
		elseif not buffactive.Barfire and spell_recasts[60] < spell_latency then
			windower.chat.input('/ma "Barfire" <me>')
		elseif not buffactive.Barparalyze and spell_recasts[74] < spell_latency then
			windower.chat.input('/ma "Barparalyze" <me>')
		end
	end
end

function user_self_command(commandArgs, eventArgs)
	if commandArgs[1] == 'rad' then
       send_command('input /echo waiting; wait 3.5; input //temps buy radialens')
       add_to_chat(158,'Radialens')
	elseif commandArgs[1] == 'ewz' then
	   send_command('input /echo waiting; wait 3.5; input //ew z')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew1' then
	   send_command('input /echo waiting; wait 3.5; input //ew 1')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew2' then
	   send_command('input /echo waiting; wait 3.5; input //ew 2')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew3' then
	   send_command('input /echo waiting; wait 3.5; input //ew 3')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew4' then
	   send_command('input /echo waiting; wait 3.5; input //ew 4')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew5' then
	   send_command('input /echo waiting; wait 3.5; input //ew 5')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew6' then
	   send_command('input /echo waiting; wait 3.5; input //ew 6')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew7' then
	   send_command('input /echo waiting; wait 3.5; input //ew 7')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew8' then
	   send_command('input /echo waiting; wait 3.5; input //ew 8')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew9' then
	   send_command('input /echo waiting; wait 3.5; input //ew 9')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew10' then
	   send_command('input /echo waiting; wait 3.5; input //ew 10')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew11' then
	   send_command('input /echo waiting; wait 3.5; input //ew 11')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew12' then
	   send_command('input /echo waiting; wait 3.5; input //ew 12')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew13' then
	   send_command('input /echo waiting; wait 3.5; input //ew 13')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew14' then
	   send_command('input /echo waiting; wait 3.5; input //ew 14')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'ew15' then
	   send_command('input /echo waiting; wait 3.5; input //ew 15')
       add_to_chat(158,'Zoning')
	elseif commandArgs[1] == 'stop' then
       windower.ffxi.run(false)
       windower.ffxi.follow()
	   add_to_chat(158,'Chillin')
	elseif commandArgs[1] == 'food' then
       send_command('input /item "Pear Crepe" <me>')
       add_to_chat(158,'Eating')
	elseif commandArgs[1] == 'dbuff' then
       send_command('input /ja "Composure" <me>; wait 2.5; input /ja "Saboteur" <me>; wait 2.5; input /ma "Dia III" <bt>; wait 4; input /ma "Distract III" <bt>; wait 4; input /ma "Frazzle III" <bt>; wait 4; input /ma "Slow II" <bt>; wait 4; input /ma "Paralyze" <bt>')
       add_to_chat(158,'DBuffing')
	elseif commandArgs[1] == 'sil' then
       send_command('input /ja "Composure" <me>; wait 2.5; input /ja "Saboteur" <me>; wait 2.5; input /ma "Silence" <bt>')
       add_to_chat(158,'Silencing')
	elseif commandArgs[1] == 'bli' then
       send_command('input /ja "Composure" <me>; wait 2.5; input /ja "Saboteur" <me>; wait 2.5; input /ma "Blind" <bt>')
       add_to_chat(158,'Blinding')
	elseif commandArgs[1] == 'pois' then
       send_command('input /item "Poison Buffer" <me>')
       add_to_chat(158,'Poison Buffer')
	elseif commandArgs[1] == 'charm' then
       send_command('input /item "Charm Buffer" <me>')
       add_to_chat(158,'Charm buffer')
	elseif commandArgs[1] == 'wing1' then
       send_command('input /item "Lucid Wings I" <me>')
       add_to_chat(158,'Lucid Wings I')
	elseif commandArgs[1] == 'wing2' then
       send_command('input /item "Lucid Wings II" <me>')
       add_to_chat(158,'Lucid Wings II')
	elseif commandArgs[1] == 'wing3' then
       send_command('input /item "Daedalus wing" <me>')
       add_to_chat(158,'Daedalus wing')
	elseif commandArgs[1] == 'super' then
       send_command('input /item "Super Revitalizer" <me>')
       add_to_chat(158,'Super Revitalizer')
	elseif commandArgs[1] == 'doom' then
       send_command('input /item "Savior\'s Tonic" <me>')
       add_to_chat(158,'Savior tonic')
	elseif commandArgs[1] == 'amne' then
       send_command('input /item "Moneta\'s Tonic"  <me>')
       add_to_chat(158,'Monetas Tonic')
	elseif commandArgs[1] == 'petri' then
       send_command('input /item "Mirror\'s Tonic" <me>')
       add_to_chat(158,'Mirrors Tonic')
	elseif commandArgs[1] == 'pote' then
       send_command('input /item "Champion\'s Drink" <me>')
       add_to_chat(158,'Champions Drink')
	end
end