-- sorry im not doing this shit myself
-- this was done by claude crucify me as much as you want
-- i value my time and don't want to waste it on shit like this

-- rtx

AddCSLuaFile()

SandSwep = SandSwep or {}

local data = { Texts = {}, Guns = {} }
SandSwep.IWPUpgradeData = data

data.Texts = {
    { "Addition of a mobile counter-weight", "A counter-weight is installed as an additional component into the receiver to reduce recoil by means of counter force." },
    { "Automatic two-position gas regulator", "Installation of a special mechanism to protect the weapon from dirt." },
    { "Automatic round feeding", "Installation of a mechanism with mobile components that increase round feeding speed when the weapon is fired." },
    { "Built-in recoil amortization system", "An integrated improvement that is normally used for sniper rifles in view of the considerable increase in the weapon's weight." },
    { "Reinforced return spring", "The reinforced spring is used to increase bullet speed." },
    { "Addition of a balancing element", "A synthetic element installed onto rods ensures that they move strictly as intended, increasing accuracy." },
    { "Titanium return mechanism rods", "Titanium rods can endure a much higher rate of fire than regular rods." },
    { "Return mechanism sleeve thickener", "Thickening of the sleeve allows barrel pressure to be increased, improving bullet speed." },
    { "Solid bolt installation", "This fairly expensive modification is actually common for new generation weapons." },
    { "Directed gas energy", "Reducing the gas chamber diameter by means of synthetic thickeners considerably increases bullet speed." },
    { "Installation of an additional gas piston", "A second piston moves the counter-weight, compensating for the bolt mechanism movement impulse." },
    { "Change to a roller system with a semi-free bolt", "Often used in modern weaponry, a roller locking system reduces recoil and improves groupings." },
    { "Impact-resistant polymer stock", "The advantage of this European standard modification is reduced weight without a fall in reliability." },
    { "Ergonomic receiver shape", "A more convenient handle shape, which allows for better handling of the weapon when firing on the move." },
    { "Inclined handle", "A light mobile component is installed in the inclined handle to stabilize the weapon by creating a counter-effect to recoil when the weapon is fired." },
    { "Smoothing receiver groove and indent sputter", "This sputter prevents the barrel from overheating, removes manufacturing defects and significantly increases the barrel's life cycle." },
    { "Balanced impact-free system", "Upgrade of the weapon's automatic components that requires a number of parts to be replaced. Improves accuracy." },
    { "Addition of a blowback speed reduction device", "A special component installed into the bolt mechanism to soften bolt movement and reduce recoil." },
    { "Amortization of the return mechanism", "Installation of thickeners onto mobile parts of the mechanism ensures that the barrel deviates from the target less during firing." },
    { "Gas energy collection system", "This system collects some of the gases using the bolt section to improve its movement." },
    { "Forced cooling", "On its way back to its starting position, the bolt redirects the air flow via the barrel chamber, cooling it." },
    { "Gas piston installation", "Installation of a gas pistol stops gases from entering the bolt frame, which considerably reduces weapon dirtiness." },
    { "Addition of a stopping device", "A synthetic component immediately in front of the bolt movement area, which compresses it significantly to improve firing accuracy." },
    { "Conversion to a two rod system", "Replacement of the return mechanism with a more powerful version comprising two guiding rods and return springs. Increases the weapon's rate of fire." },
    { "Increased magazine capacity", "Replacing a standard magazine with a bigger one." },
    { "Rapid automatic release", "Despite the name, it is the bolt that is replaced, as it has to endure the consequences of an improved rate of fire." },
    { "Addition of longitudinal grooves", "The purpose of tilted grooves on the receiver is to reduce friction and catch small particles, preventing contamination of the bolt section." },
    { "Installation of a gas vent with a moving block", "Gas vent comes with a block that moves at the same speed, taking on part of the recoil." },
    { "Creeping bolt installation", "The weapon's bolt slides along the barrel, preventing upward movement of the muzzle section." },
    { "Installation of a \"smart compensation\" component", "A link fixes the position of the barrel and if the barrel moves, additional compensation holes are opened." },
    { "Bolt hammer compensator", "The purpose of the bolt hammer compensator is to absorb some of the recoil, improving groupings when firing in bursts." },
    { "Forcing trigger delay device", "Allows the rate of fire to be increased at the cost of accuracy and reliability." },
    { "Composite firing mechanism components", "A special selection of components made from various materials specific to that weapon. It may not be cheap, but it increases the life cycle of your firearm." },
    { "Installation of an impactless firing mechanism system", "The impactless system pierces the round instead of striking it by means of a special hammer, which makes the firing process considerably softer." },
    { "Additional return spring", "Installation of an additional spring with a reverse coil to reduce recoil without sacrificing flatness." },
    { "Installation of a distribution link", "A link that is opened by gases and closed by the return mechanism itself, which allows part of the gas energy to be used to operate the return mechanism." },
    { "Impact-resistant polymer components for automatic elements", "The fashion for polymer components has not only paid off, but it has also become quite a popular upgrade." },
    { "Installation of a barrel closing device", "A special component seals the barrel in an airtight manner to increase pressure when a shot is fired." },
    { "Bolt section thickening with synthetic inserts", "Thickening of the bolt section prevents energy dissipation, which improves flatness." },
    { "Protective return mechanism component sputter", "Protective sputter increases reliability and, more importantly, ensures airtightness, which prevents energy dissipation." },
    { "Inertia delay mechanism", "A component installed on the rear side of the receiver that reduces bolt speed. Installed to improve effectiveness of aimed fire." },
    { "Pneumatic stock", "A pneumatic stock is used to reduce recoil during burst fire." },
    { "Ergonomic stock", "A more modern stock, which takes account of the specific nature of human physiology." },
    { "Installation of an amortization shoulder rest", "A mobile shoulder rest considerably reduces recoil impact on the body." },
    { "Lengthening the bolt frame shock buffer", "Partial lengthening of the bolt frame into the stock allows flatness to be increased at the cost of more recoil." },
    { "Installation of a \"floating\" barrel", "The lack of big gas chambers and barrel mounting on the forward grip has a positive effect on accuracy." },
    { "Optimized compensation muzzle brake", "Replacement of a dated component with a more modern one reduces recoil." },
    { "Installation of a barrel with a polygon rifled section", "Polygon rifling is usually performed to improve accuracy." },
    { "Rifled sniper rifle canals", "A peculiar barrel replacement for weapons with good flatness characteristics that improves their accuracy." },
    { "Protective bolt section sputter", "Protective sputter increases reliability and, more importantly, ensures airtightness, which prevents excessive energy dissipation." },
    { "Short movement gas piston", "A replacement of the automatic parts is more of an optimization than improvement of the gas piston. Provides a considerable increase in the weapon's rate of fire." },
    { "Addition of counter-weight to the steel box", "A simple addition of weight to the front of the receiver to reduce recoil." },
    { "Modular receiver", "A modification used exclusively for barrels with solid bullpup receivers, which simplifies maintenance of the weapon." },
    { "High durability alloy receiver", "A high durability receiver helps assault rifles endure combat conditions on a daily basis." },
    { "Soft release", "One of the simplest and most popular modifications, which allows trigger resistance to be reduced. Simple and handy." },
    { "Springless release", "Removal of the combat spring allows the first shot to be made half a second earlier. It may not be much, but it can save your life." },
    { "Protective firing mechanism component sputter", "Protective sputter makes misfiring due to firing mechanism malfunction impossible." },
    { "Longer barrel", "Replacement of a regular barrel with a longer one improves accuracy and flatness." },
    { "Installation of a barrel with cooling fins", "This modification is used to reduce the harm caused by excessive firing rate modifications." },
    { "Installation of a barrel with a simplified rifled section", "This barrel is intended to increase the kill zone in close-quarter combat and is therefore not suitable for accurate fire. Improves the rate of fire due to the simplification of the rifled part of the barrel." },
    { "Additional threaded canals in the barrel", "Installation of a barrel with additional threaded canals improves bullet speed and weapon accuracy at the cost of a considerable increase in recoil." },
    { "Sinusoidal rifling of barrel chamber", "Allows barrel heat to be reduced and increases the rate of fire." },
    { "Mobile counter-weight", "Installation of a mobile component into the stock, which creates a counter-effect when the weapon is fired." },
    { "Installation of a bolt assembly gas buffer", "When the weapon is fired, some of the powder gases are removed from the barrel into the cavity behind the bolt, ensuring that it stops smoothly on the way back." },
    { "Rod movement synchronization", "Synchronization is achieved by means of a cog, which allows flatness to be increased." },
    { "Boltless fixing of the firing mechanism", "Boltless fixing allows for automatic load to be increased, considerably improving the weapon's rate of fire." },
    { "Additional cooling jacket", "Installation of jackets helps to address increases in the weapon's rate of fire, which produce additional heat that must be controlled." },
    { "Moving bolt section", "Provides an increase in rate of fire without overloading other parts through additional recoil." },
    { "Reinforced and fully closed bolt", "A heavier and closed bolt prevents the pistol's bolt section from malfunctioning." },
    { "Installation of a closing insert with a shaped spiral groove", "Installation of a steel insert helps to reduce recoil." },
    { "Improved trigger mechanism", "Modification of the gun's trigger mechanism to reduce recoil." },
    { "Shortened barrel section", "A more technological shortened barrel improves the weapon's rate of fire without sacrificing flatness and accuracy." },
    { "Chrome plating of the internal side of the barrel", "Chrome plating improves the barrel's life cycle." },
    { "Sinusoidal rifling of barrel", "Allows barrel heat to be reduced and increases the rate of fire without sacrificing flatness." },
    { "Solid steel frame", "In this case the frame is more reliable than composite." },
    { "Changing handle shape with a straight rear section", "A change in the rear section makes for a more ergonomic handle shape." },
    { "Amortization handle", "An amortization handle reduces recoil." },
    { "Soft release", "One of the simplest and most popular modifications, which allows for trigger resistance to be reduced. Simple and handy." },
    { "Increased trigger bolt head", "A modern modification which prevents the weapon from bolt section detachment." },
    { "Bolt section barrel closing system", "Provides an increase in flatness thanks to improved transfer of impulse to the bullet." },
    { "Slow bolt backward movement system", "Softens recoil by slowing down bolt section movement." },
    { "Installation of a short movement recoil energy use arrangement", "A replacement of the automatic parts is more of an optimization than improvement of the gas piston. This considerably improves the weapon's rate of fire." },
    { "Transferring the barrel compensator/flash reducer onto the frame", "Unloading the barrel allows recoil to be reduced considerably." },
    { "Polymer pistol frame", "A technical replacement of the pistol frame with a lighter one does not affect the weapon's reliability." },
    { "Ergonomic handle", "A more modern and comfortable handle simplifies weapon handling." },
    { "Double trigger firing mechanism", "The trigger is armed by the first shot, with all other shots occurring during automatic trigger arming." },
    { "Modular firing mechanism", "A modular firing mechanism provides easier maintenance and parts replacement, as well as certain improvements in ease of use." },
    { "Increased magazine capacity", "Magazine capacity increase without increasing weapon part length" },
    { "Polymer recoil buffer", "A small buffer that takes on some of the recoil." },
    { "Combined two spring return module", "Installation of this module considerably improves groupings without sacrificing firing speed." },
    { "Integrated barrel lifting compensator", "Introduction of additional compensation holes brings about a significant reduction in recoil." },
    { "Long barrel section", "Replacement of a regular barrel with a longer one improves accuracy and flatness, but reduces the rate of fire." },
    { "Pneumatic booster installation", "A pneumatic booster allows some of the recoil to be converted into higher barrel pressure, increasing muzzle velocity." },
    { "A handle with a changed shape with replaceable plates", "The possibility of choosing a suitable plate makes for a more ergonomic handle shape." },
    { "Installation of a barrel with a simplified rifled section", "A simplified rifled part is useful for close-quarter combat where the emphasis is on the rate of fire rather than accuracy." },
    { "Protective body thickeners", "Protective thickening flaps should protect the weapon from dirt and impact." },
    { "Safe release device", "Allows the same pressure to be applied to the trigger from the first to the last shot, which has a positive effect on ease of use." },
    { "Barrel skew closing system", "Improves flatness thanks to improved transfer of impulse to the bullet." },
    { "Installation of a barrel with a polygon rifled section", "Polygon rifling is usually performed to improve accuracy of sniper rifles." },
    { "\"Double\" firing mode", "A new technological development that allows a simple adjustment to change the firing mechanism mode - another step toward better ergonomics and easy weapon adjustment." },
    { "Protective bolt section sputter", "Sputter protects weapons from early wear." },
    { "Installation of a long barrel movement arrangement", "Long bolt movement gives a bullet greater energy." },
    { "Perforated barrel section", "Barrel perforation causes a reduction in recoil with gas escaping via special holes." },
    { "Addition of rubber separators.", "Separators take on some of the recoil." },
    { "Installation of a return spring amortization component", "This modification is only possible if a return spring has been installed into the handle." },
    { "Firing mechanism with partial pre-arming", "Partial arming allows firing accuracy to be improved." },
    { "Installation of a short bolt movement arrangement", "Short movement considerably increases the weapon's rate of fire without sacrificing flatness." },
    { "Increased bolt movement", "By increasing bolt movement and reinforcing the return mechanism appropriately, you can improve flatness." },
    { "Three round burst firing mode", "Improvement of the pistol's automatic parts suitable for three round burst fire." },
    { "Short movement firing mechanism", "Once the first shot is fired, half the trigger movement is required to make subsequent shots." },
    { "Titanium frame", "An expensive frame for a weapon that will serve a long time." },
    { "Installation of an arming component", "The arming component considerably reduces the amount of pressure required on the trigger, improving accuracy." },
    { "Installation of a trigger release regulation mechanism", "Modernization that allows the trigger mechanism to be smoother, which is important for snipers." },
    { "Semi-free bolt with a roller system", "Often used in Western weaponry, a roller locking system reduces recoil and improves groupings." },
    { "Firing amortization system", "A special mechanism takes on some of the impact during firing, which makes shooting the weapon more comfortable." },
    { "Tuning of automatic parts using sputter", "Sputter prevents energy from dispersing, which increases bullet impulse." },
    { "Long firing mechanism rod system", "Installation of a long firing mechanism rod allows a sniper rifle to be fired in automatic mode." },
    { "Installation of a perforated steel jacket", "Intended for weapons that are used often, the jacket protects them from early wear." },
    { "Effective compensation muzzle brake", "A more technological and more recoil dampening component than used in regular automatic weapons." },
    { "Installation of a heavy barrel section with polygon rifling", "A more modern and suitable barrel for sniper fire at very long range." },
    { "Amortization stock component", "A rubberized recoil-softening part is often used on factory-made stocks for large caliber sniper rifles." },
    { "Adjustable stock with a cheek pad", "An adjustable stock with a cheek pad is useful for firing from both convenient and inconvenient positions." },
    { "Hydraulic stock recoil buffer", "A component for large caliber weapons with powerful recoil installed in the stock." },
    { "Installation of an advance notice trigger", "This component allows the shooter to get a feel for the moment at which the shot is fired, improving firing accuracy." },
    { "Installation of an automatic three-position gas regulation device", "As sniper rifles are more demanding in terms of maintenance than regular weapons, they can be upgraded with three-positional gas regulation devices." },
    { "Installation of a stopping device", "A stopping device affects the blowback mechanism, improving firing precision." },
    { "Longitudinal fullers of the barrel section", "Longitudinal fullers of the barrel section prevent the barrel from overheating and dirt contamination." },
    { "Sinusoidal rifling of barrel chamber", "Sinusoidal rifling of the barrel chamber is usually performed on assault weapons to increase their rate of fire." },
    { "Heat absorbing components", "In absorbing some of the heat, the components reduce weapon temperature changes during firing." },
    { "Installation of a special moving parts buffer", "A moving parts buffer evenly distributes recoil throughout the weapon when it is fired, making it less pronounced." },
    { "Long gas piston movement", "A longer movement of the gas piston slightly increases weapon length, with a serious improvement in flatness." },
    { "Even forced cooling system", "Symmetrical force cooling of a part of the barrel happens due to the work of an ejector and prevents weapon overheating." },
    { "Addition of an active counter-weight", "An active counter-weight moves from the bolt frame, partially compensating for recoil." },
    { "Installation of a blowback roller compensation system", "Installation of additional roller parts reduces recoil." },
    { "Installation of a self-regulating counter-weight", "When the weapon is fired, the bolt frame counter-weight moves in the opposite direction to the bolt, which allows for more comfortable firing of the machine gun." },
    { "Open bolt firing systems", "Replacement of the weapon's bolt mechanism with a more suitable design, which improves the rate of fire." },
    { "Addition of thermal regulation jackets", "An important modification that protects the weapon from air temperature effects during firing." },
    { "External barrel finning", "A technological improvement, finning requires extreme precision to prevent the formation of overheating points on the barrel." },
    { "High-durability, thermal resistant alloys", "A change of material reduces barrel damage from uneven heating during firing, which allows the weapon's rate of fire to be increased." },
    { "Changing barrel geometry", "Replacement of the barrel with a more modern version allows for a considerable increase in accuracy." },
    { "Increased rest size", "A larger rest allows for accurate fire." },
    { "Built-in spring-based recoil buffer", "An amortization spring recoil buffer partially removes the discomfort experienced when firing a hand-held machine gun." },
    { "Additional bolt assembly gas buffer", "A bolt assembly buffer position in the stock takes on and absorbs most of the recoil." },
    { "Increased box magazine capacity", "A lighter yet higher-capacity polycarbonate box magazine, which offsets some of the weight increase." },
    { "High durability alloy barrel", "High durability materials slow down wear and tear of the weapon's barrel." },
    { "Longer barrel sections", "Replacement of a regular barrel with a longer one improves flatness." },
    { "Longitudinal gas venting canals", "The introduction of gas venting canals to the barrel not only prevents it from collecting dirt, but also partially redirects recoil into the barrel itself." },
    { "Barrel balancing system", "The barrel balancing system includes several mobile pistons that make a weapon more stable when held." },
    { "Lighter stock", "Lighter version of the standard stock." },
    { "Ergonomic stock", "A more modern and comfortable stock simplifies weapon handling." },
    { "Mercury recoil absorber", "A mercury recoil absorber is located in the weapon's stock, partially consuming some of the recoil when the weapon is fired." },
    { "Poly-material components", "The fashion for plastic components has not only paid off, but it has also become quite a popular upgrade." },
    { "Low impulse firing mechanism", "A low impulse firing mechanism ensures less recoil than older versions." },
    { "Protective component sputter", "Protective sputter makes misfiring due to mechanism malfunction impossible." },
    { "Barrel closing system", "When a shot is fired, a component opens a path into the barrel and returns to the closed position by means of a lengthwise sliding movement of the forward grip." },
    { "Treatment of the barrel", "Treatment of the internal surface of the barrel protects it from mechanical damage." },
    { "Synthetic barrel thickener", "Synthetic thickening of the barrel cavity causes a considerable improvement in groupings." },
    { "Inclined handle", "The cavity inside the handle allows the weapon's weight to be reduced." },
    { "Component adjustment", "Adjustment of components allows the weapon to last longer without jamming." },
    { "Longer barrel section", "Replacement of a regular barrel with a longer one improves flatness." },
    { "Dynamic barrel thickener", "Thickening with poly-materials allows barrel pressure to be increased, improving bullet speed." },
    { "Impact-resistant polymer stock", "A lighter poly-material allows the weapon's weight to be reduced." },
    { "Anti-corrosive coating", "A special coating protects the weapon from the elements." },
    { "Addition of an impulse counter-weight", "A free-moving impulse counter-weight component, which moves from the bolt when the weapon is fired and absorbs some of the recoil." },
    { "Installation of a round positioning unit", "Thanks to firm positioning of the round as it is fired, the bullet continues on a straight path and hits the target." },
    { "Installation of an inertial automatic system", "An inertial automatic system allows the pump-action mechanism on regular shotguns to be converted into a self-cocking one." },
    { "Magazine capacity increase", "Magazine capacity increase without increasing weapon part length" },
    { "Application of a protective sputter to the internal part of the barrel", "This sputter prevents the barrel from overheating, removes manufacturing defects and significantly increases the barrel's life cycle." },
    { "Cylindrical drilling of barrel", "Cylindrical drilling of barrel helps to improve the weapon's rate of fire without affecting accuracy." },
    { "Semi-free bolt with a roller system", "Often used in weaponry, a roller locking system reduces recoil and improves groupings." },
    { "Unified blowback module", "A unified blowback module is one of the best technological solutions for reducing recoil." },
    { "Addition of an active counter-weight to the barrel jacket", "When the weapon is fired, an active counter-weight simultaneously moves to the muzzle section of the barrel, thus compensating for part of the recoil." },
    { "Addition of a counter-weight", "Addition of a mass component to the weapon to reduce recoil." },
    { "Gas motor installation", "A gas motor is used in self-cocking shotguns for semi-automatic fire." },
    { "Installation of an automatic driving rod", "An automatic driving rod improves a weapon's precision." },
    { "Use of gas energy", "Special gas exit canals around the drum part of the weapon that reduce recoil." },
    { "Addition of diagonal cam slots onto the drum", "Addition of diagonal cam slots onto the drum, which speed up rotation of the mechanism which uses gas energy." },
}

data.Guns.an94 = {
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.867, RecoilLateral = 1.1 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.595, Wear = 0.661 } } },
        { Tier = 3, Parent = 2, { T = 3, P = "rpm", S = { RPM = 1.125 } }, { T = 4, P = "recoil", S = { Recoil = 0.575, RecoilLateral = 1.565 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 5, P = "velocity", S = { Spread = 0.974, Velocity = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.779 } }, { T = 7, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 8, P = "velocity", S = { Spread = 0.921, Velocity = 1.15 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.73, Wear = 0.823 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.947, Velocity = 1.1 } }, { T = 11, P = "recoil", S = { Recoil = 0.742, RecoilLateral = 1.249 } } },
        { Tier = 3, Parent = 2, { T = 12, P = "accuracy", S = { Spread = 0.706 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimTime = 0.927, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.927 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.898 } }, { T = 16, P = "velocity", S = { Spread = 0.921, Velocity = 1.15 } } },
    },
}
data.Guns.ak103 = {
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.819, RecoilLateral = 1.212 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.5, Wear = 0.7 } } },
        { Tier = 3, Parent = 2, { T = 17, P = "accuracy", S = { Spread = 0.841 } }, { T = 18, P = "recoil", S = { Recoil = 0.718, RecoilLateral = 1.331 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.917 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.883 } }, { T = 7, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 8, P = "velocity", S = { Spread = 0.957, Velocity = 1.187 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.967, MalfunctionChance = 0.833, Wear = 0.8 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.978, Velocity = 1.124 } }, { T = 11, P = "recoil", S = { Recoil = 0.785, RecoilLateral = 1.244 } } },
        { Tier = 3, Parent = 2, { T = 20, P = "rpm", S = { RPM = 1.125 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimTime = 0.917, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.792 } } },
    },
}
data.Guns.ak12 = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.767, Wear = 0.8 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.952, Velocity = 1.101 } }, { T = 21, P = "rpm", S = { RPM = 1.092 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.2, Wear = 0.65 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.879, RecoilLateral = 0.455 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.5, Wear = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.725, RecoilLateral = 0.552 } }, { T = 23, P = "accuracy", S = { Spread = 0.8 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.917 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.846 } }, { T = 7, P = "rpm", S = { RPM = 1.092 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.154 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.792 } }, { T = 16, P = "velocity", S = { Spread = 0.929, Velocity = 1.152 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.aks74n = {
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.814, RecoilLateral = 1.216 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.5, Wear = 0.7 } } },
        { Tier = 3, Parent = 2, { T = 17, P = "accuracy", S = { Spread = 0.841 } }, { T = 18, P = "recoil", S = { Recoil = 0.713, RecoilLateral = 1.325 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.917 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.883 } }, { T = 7, P = "rpm", S = { RPM = 1.069 } } },
        { Tier = 3, Parent = 2, { T = 8, P = "velocity", S = { Spread = 0.957, Velocity = 1.149 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.967, MalfunctionChance = 0.833, Wear = 0.8 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.978, Velocity = 1.099 } }, { T = 11, P = "recoil", S = { Recoil = 0.78, RecoilLateral = 1.243 } } },
        { Tier = 3, Parent = 2, { T = 20, P = "rpm", S = { RPM = 1.115 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimTime = 0.917, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.792 } } },
    },
}
data.Guns.aks74un = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.043 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.919 } }, { T = 28, P = "recoil", S = { Recoil = 0.869, RecoilLateral = 1.039 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.811, RecoilLateral = 1.096 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.94, RecoilLateral = 1.007 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.839 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.811, RecoilLateral = 1.096 } }, { T = 30, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.924, RecoilLateral = 1.024 } } },
        { Tier = 2, Parent = 1, { T = 32, P = "rpm", S = { RPM = 1.064 } }, { T = 33, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.758 } } },
        { Tier = 3, Parent = 2, { T = 34, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.924, RecoilLateral = 1.024 } } },
        { Tier = 2, Parent = 1, { T = 7, P = "rpm", S = { RPM = 1.064 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.114 } } },
    },
}
data.Guns.ak105 = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.043 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.919 } }, { T = 28, P = "recoil", S = { Recoil = 0.816, RecoilLateral = 1.091 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.718, RecoilLateral = 1.218 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.915, RecoilLateral = 1.027 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.839 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.718, RecoilLateral = 1.218 } }, { T = 30, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.887, RecoilLateral = 1.059 } } },
        { Tier = 2, Parent = 1, { T = 32, P = "rpm", S = { RPM = 1.064 } }, { T = 33, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.758 } } },
        { Tier = 3, Parent = 2, { T = 34, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.887, RecoilLateral = 1.059 } } },
        { Tier = 2, Parent = 1, { T = 7, P = "rpm", S = { RPM = 1.064 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.114 } } },
    },
}
data.Guns.ash12 = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.046 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.86, Wear = 0.9 } }, { T = 28, P = "recoil", S = { Recoil = 0.895, RecoilLateral = 1.01 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.842, RecoilLateral = 1.075 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.956, RecoilLateral = 0.986 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.86, Wear = 0.85 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.83, RecoilLateral = 1.062 } }, { T = 30, P = "handling", S = { AimTime = 0.926 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.932, RecoilLateral = 1.012 } } },
        { Tier = 2, Parent = 1, { T = 32, P = "rpm", S = { RPM = 1.069 } }, { T = 33, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.86, Wear = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 34, P = "handling", S = { AimTime = 0.926 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.954, RecoilLateral = 1.008 } } },
        { Tier = 2, Parent = 1, { T = 7, P = "rpm", S = { RPM = 1.069 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.123 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 15 } },
    },
}
data.Guns.auga1 = {
    {
        { Tier = 1, Parent = 0, { T = 37, P = "reliability", S = { Spread = 0.95, MalfunctionChance = 0.8, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.94, MalfunctionChance = 0.6, Wear = 0.821 } }, { T = 38, P = "velocity", S = { Spread = 0.97, Velocity = 1.092 } } },
        { Tier = 3, Parent = 2, { T = 30, P = "handling", S = { AimTime = 0.7 } }, { T = 23, P = "accuracy", S = { Spread = 0.826 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 39, P = "velocity", S = { Velocity = 1.045 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.97, Velocity = 1.092 } }, { T = 21, P = "rpm", S = { RPM = 1.083 } } },
        { Tier = 3, Parent = 2, { T = 12, P = "accuracy", S = { Spread = 0.879 } }, { T = 29, P = "recoil", S = { Recoil = 0.743, RecoilLateral = 0.799 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.835, RecoilLateral = 0.936 } } },
        { Tier = 2, Parent = 1, { T = 40, P = "reliability", S = { Spread = 0.93, MalfunctionChance = 0.6, Wear = 0.75 } }, { T = 6, P = "accuracy", S = { Spread = 0.883 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.146 } }, { T = 8, P = "velocity", S = { Spread = 0.955, Velocity = 1.138 } } },
    },
}
data.Guns.auga3 = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.86, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.939, Velocity = 1.099 } }, { T = 21, P = "rpm", S = { RPM = 1.083 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.5, Wear = 0.75 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.892, RecoilLateral = 0.561 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.7, Wear = 0.821 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.76, RecoilLateral = 0.526 } }, { T = 23, P = "accuracy", S = { Spread = 0.756 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.921 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.815 } }, { T = 7, P = "rpm", S = { RPM = 1.083 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.139 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.219 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.881 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.802 } }, { T = 16, P = "velocity", S = { Spread = 0.909, Velocity = 1.149 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.f2000 = {
    {
        { Tier = 1, Parent = 0, { T = 37, P = "reliability", S = { Spread = 0.95, MalfunctionChance = 0.8, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.94, MalfunctionChance = 0.6, Wear = 0.821 } }, { T = 38, P = "velocity", S = { Spread = 0.97, Velocity = 1.101 } } },
        { Tier = 3, Parent = 2, { T = 30, P = "handling", S = { AimTime = 0.7 } }, { T = 23, P = "accuracy", S = { Spread = 0.826 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 39, P = "velocity", S = { Velocity = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.97, Velocity = 1.101 } }, { T = 21, P = "rpm", S = { RPM = 1.071 } } },
        { Tier = 3, Parent = 2, { T = 12, P = "accuracy", S = { Spread = 0.879 } }, { T = 29, P = "recoil", S = { Recoil = 0.717, RecoilLateral = 0.79 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.818, RecoilLateral = 0.937 } } },
        { Tier = 2, Parent = 1, { T = 40, P = "reliability", S = { Spread = 0.93, MalfunctionChance = 0.6, Wear = 0.75 } }, { T = 6, P = "accuracy", S = { Spread = 0.883 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.124 } }, { T = 8, P = "velocity", S = { Spread = 0.955, Velocity = 1.152 } } },
    },
}
data.Guns.f2000t = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.86, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.939, Velocity = 1.101 } }, { T = 21, P = "rpm", S = { RPM = 1.071 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.5, Wear = 0.75 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.884, RecoilLateral = 0.528 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.7, Wear = 0.821 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.733, RecoilLateral = 0.546 } }, { T = 23, P = "accuracy", S = { Spread = 0.756 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.921 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.815 } }, { T = 7, P = "rpm", S = { RPM = 1.071 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.118 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.226 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.881 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.802 } }, { T = 16, P = "velocity", S = { Spread = 0.909, Velocity = 1.152 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.g36e = {
    {
        { Tier = 1, Parent = 0, { T = 37, P = "reliability", S = { Spread = 0.917, MalfunctionChance = 0.625, Wear = 0.536 } } },
        { Tier = 2, Parent = 1, { T = 41, P = "accuracy", S = { Spread = 0.794 } } },
        { Tier = 3, Parent = 2, { T = 30, P = "handling", S = { AimTime = 0.741 } }, { T = 23, P = "accuracy", S = { Spread = 0.752 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 42, P = "recoil", S = { Recoil = 0.95, RecoilLateral = 0.843 } } },
        { Tier = 2, Parent = 1, { T = 43, P = "handling", S = { AimTime = 0.828 } }, { T = 44, P = "recoil", S = { Recoil = 0.889, RecoilLateral = 0.759 } } },
        { Tier = 3, Parent = 2, { T = 45, P = "velocity", S = { Spread = 0.9, Velocity = 1.15 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 46, P = "accuracy", S = { Spread = 0.9 } } },
        { Tier = 2, Parent = 1, { T = 47, P = "recoil", S = { Recoil = 0.889, RecoilLateral = 0.759 } } },
        { Tier = 3, Parent = 2, { T = 48, P = "velocity", S = { Spread = 0.9, Velocity = 1.15 } }, { T = 49, P = "accuracy", S = { Spread = 0.752 } } },
    },
}
data.Guns.ace22 = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.873, Wear = 0.833 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.947, Velocity = 1.128 } }, { T = 21, P = "rpm", S = { RPM = 1.08 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.545, Wear = 0.708 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.892, RecoilLateral = 0.523 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.727, Wear = 0.792 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.76, RecoilLateral = 0.526 } }, { T = 23, P = "accuracy", S = { Spread = 0.783 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.912 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.834 } }, { T = 7, P = "rpm", S = { RPM = 1.08 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.133 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.868 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.781 } }, { T = 16, P = "velocity", S = { Spread = 0.921, Velocity = 1.193 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.ace31 = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.046 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.873, Wear = 0.917 } }, { T = 28, P = "recoil", S = { Recoil = 0.862, RecoilLateral = 1.054 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.793, RecoilLateral = 1.13 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.936, RecoilLateral = 1.015 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.873, Wear = 0.833 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.793, RecoilLateral = 1.13 } }, { T = 30, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.917, RecoilLateral = 1.036 } } },
        { Tier = 2, Parent = 1, { T = 32, P = "rpm", S = { RPM = 1.069 } }, { T = 33, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.873, Wear = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 34, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.917, RecoilLateral = 1.036 } } },
        { Tier = 2, Parent = 1, { T = 7, P = "rpm", S = { RPM = 1.069 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.123 } } },
    },
}
data.Guns.groza = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 11, P = "recoil", S = { Recoil = 0.87, RecoilLateral = 0.991 } }, { T = 50, P = "reliability", S = { Spread = 0.957, MalfunctionChance = 0.8, Wear = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 51, P = "rpm", S = { RPM = 1.114 } }, { T = 12, P = "accuracy", S = { Spread = 0.861 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.917, RecoilLateral = 1.009 } } },
        { Tier = 2, Parent = 1, { T = 38, P = "velocity", S = { Spread = 0.981, Velocity = 1.1 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.848, RecoilLateral = 0.959 } }, { T = 23, P = "accuracy", S = { Spread = 0.861 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.917, RecoilLateral = 1.009 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.896 } }, { T = 40, P = "reliability", S = { Spread = 0.957, MalfunctionChance = 0.8, Wear = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.114 } }, { T = 8, P = "velocity", S = { Spread = 0.963, Velocity = 1.15 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 52, P = "recoil", S = { Recoil = 0.917, RecoilLateral = 1.009 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.7 } } },
        { Tier = 3, Parent = 2, { T = 53, P = "reliability", S = { Spread = 0.957, MalfunctionChance = 0.7, Wear = 0.75 } }, { T = 16, P = "velocity", S = { Spread = 0.963, Velocity = 1.15 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 15 } },
    },
}
data.Guns.storm = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.048 } } },
        { Tier = 2, Parent = 1, { T = 11, P = "recoil", S = { Recoil = 0.841, RecoilLateral = 1.015 } }, { T = 50, P = "reliability", S = { Spread = 0.957, MalfunctionChance = 0.8, Wear = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 51, P = "rpm", S = { RPM = 1.11 } }, { T = 12, P = "accuracy", S = { Spread = 0.844 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.898, RecoilLateral = 1.024 } } },
        { Tier = 2, Parent = 1, { T = 38, P = "velocity", S = { Spread = 0.978, Velocity = 1.043 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.812, RecoilLateral = 0.985 } }, { T = 23, P = "accuracy", S = { Spread = 0.844 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.898, RecoilLateral = 1.024 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.886 } }, { T = 40, P = "reliability", S = { Spread = 0.957, MalfunctionChance = 0.8, Wear = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.11 } }, { T = 8, P = "velocity", S = { Spread = 0.957, Velocity = 1.064 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 52, P = "recoil", S = { Recoil = 0.898, RecoilLateral = 1.024 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.7 } } },
        { Tier = 3, Parent = 2, { T = 53, P = "reliability", S = { Spread = 0.957, MalfunctionChance = 0.7, Wear = 0.75 } }, { T = 16, P = "velocity", S = { Spread = 0.957, Velocity = 1.064 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 15 } },
    },
}
data.Guns.l85a2 = {
    {
        { Tier = 1, Parent = 0, { T = 54, P = "reliability", S = { Spread = 0.957, MalfunctionChance = 0.933, Wear = 0.958 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.919 } } },
        { Tier = 3, Parent = 2, { T = 53, P = "reliability", S = { Spread = 0.957, MalfunctionChance = 0.7, Wear = 0.833 } }, { T = 16, P = "velocity", S = { Spread = 0.929, Velocity = 1.157 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 55, P = "accuracy", S = { Spread = 0.82 } } },
        { Tier = 2, Parent = 1, { T = 56, P = "handling", S = { AimTime = 0.919 } }, { T = 33, P = "reliability", S = { Spread = 0.957, MalfunctionChance = 0.833, Wear = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 57, P = "reliability", S = { Spread = 0.957, MalfunctionChance = 0.7, Wear = 0.833 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 58, P = "velocity", S = { Spread = 0.976, Velocity = 1.052 } } },
        { Tier = 2, Parent = 1, { T = 47, P = "recoil", S = { Recoil = 0.644 } } },
        { Tier = 3, Parent = 2, { T = 48, P = "velocity", S = { Spread = 0.929, Velocity = 1.157 } }, { T = 49, P = "accuracy", S = { Spread = 0.774 } } },
    },
}
data.Guns.m4a1 = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.883, Wear = 0.9 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.952, Velocity = 1.103 } }, { T = 21, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.583, Wear = 0.825 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.892, RecoilLateral = 0.561 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.75, Wear = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.76, RecoilLateral = 0.526 } }, { T = 23, P = "accuracy", S = { Spread = 0.8 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.905 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.846 } }, { T = 7, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.125 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.857 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.762 } }, { T = 16, P = "velocity", S = { Spread = 0.929, Velocity = 1.155 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.lr300 = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.883, Wear = 0.9 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.952, Velocity = 1.103 } }, { T = 21, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.583, Wear = 0.825 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.892, RecoilLateral = 0.561 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.75, Wear = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.76, RecoilLateral = 0.526 } }, { T = 23, P = "accuracy", S = { Spread = 0.8 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.905 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.846 } }, { T = 7, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.125 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.857 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.762 } }, { T = 16, P = "velocity", S = { Spread = 0.929, Velocity = 1.155 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.sg552 = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.048 } } },
        { Tier = 2, Parent = 1, { T = 11, P = "recoil", S = { Recoil = 0.912 } }, { T = 50, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.5, Wear = 0.7 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.839, RecoilLateral = 0.879 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.874, RecoilLateral = 0.98 } } },
        { Tier = 2, Parent = 1, { T = 41, P = "accuracy", S = { Spread = 0.888 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.839, RecoilLateral = 0.879 } }, { T = 23, P = "accuracy", S = { Spread = 0.829 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 59, P = "reliability", S = { Spread = 0.967, MalfunctionChance = 0.767, Wear = 0.8 } } },
        { Tier = 2, Parent = 1, { T = 60, P = "rpm", S = { RPM = 1.069 } }, { T = 61, P = "velocity", S = { Spread = 0.959, Velocity = 1.134 } } },
        { Tier = 3, Parent = 2, { T = 62, P = "rpm", S = { RPM = 1.11 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimTime = 0.911, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.732 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.7 } }, { T = 16, P = "velocity", S = { Spread = 0.939, Velocity = 1.201 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.hk416 = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.767, Wear = 0.875 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.952, Velocity = 1.101 } }, { T = 21, P = "rpm", S = { RPM = 1.071 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.2, Wear = 0.781 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.867, RecoilLateral = 0.576 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.5, Wear = 0.844 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.705, RecoilLateral = 0.567 } }, { T = 23, P = "accuracy", S = { Spread = 0.8 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.917 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.846 } }, { T = 7, P = "rpm", S = { RPM = 1.071 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.118 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.206 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.792 } }, { T = 16, P = "velocity", S = { Spread = 0.929, Velocity = 1.153 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.asval = {
    {
        { Tier = 1, Parent = 0, { T = 37, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.8, Wear = 0.871 } } },
        { Tier = 2, Parent = 1, { T = 18, P = "recoil", S = { Recoil = 0.872, RecoilLateral = 1.039 } }, { T = 38, P = "velocity", S = { Spread = 0.967, Velocity = 1.099 } } },
        { Tier = 3, Parent = 2, { T = 3, P = "rpm", S = { RPM = 1.114 } }, { T = 23, P = "accuracy", S = { Spread = 0.8 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 42, P = "recoil", S = { Recoil = 0.903, RecoilLateral = 1.041 } } },
        { Tier = 2, Parent = 1, { T = 43, P = "handling", S = { AimTime = 0.867 } } },
        { Tier = 3, Parent = 2, { T = 63, P = "handling", S = { AimTime = 0.779 } }, { T = 64, P = "recoil", S = { Recoil = 0.744, RecoilLateral = 1.182 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 5, P = "velocity", S = { Velocity = 1.053 } } },
        { Tier = 2, Parent = 1, { T = 40, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.55, Wear = 0.843 } }, { T = 6, P = "accuracy", S = { Spread = 0.864 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.114 } }, { T = 8, P = "velocity", S = { Spread = 0.933, Velocity = 1.149 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.057 } } },
        { Tier = 2, Parent = 1, { T = 50, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.55, Wear = 0.8 } } },
        { Tier = 3, Parent = 2, { T = 12, P = "accuracy", S = { Spread = 0.8 } }, { T = 29, P = "recoil", S = { Recoil = 0.744, RecoilLateral = 1.182 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.sr3m = {
    {
        { Tier = 1, Parent = 0, { T = 37, P = "reliability", S = { Spread = 0.95, MalfunctionChance = 0.73, Wear = 0.667 } } },
        { Tier = 2, Parent = 1, { T = 18, P = "recoil", S = { Recoil = 0.833, RecoilLateral = 1.062 } }, { T = 65, P = "velocity", S = { Spread = 0.917, Velocity = 1.098 } } },
        { Tier = 3, Parent = 2, { T = 30, P = "handling", S = { AimTime = 0.75 } }, { T = 23, P = "accuracy", S = { Spread = 0.736 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 5, P = "velocity", S = { Velocity = 1.051 } } },
        { Tier = 2, Parent = 1, { T = 40, P = "reliability", S = { Spread = 0.95, MalfunctionChance = 0.459, Wear = 0.571 } }, { T = 6, P = "accuracy", S = { Spread = 0.815 } } },
        { Tier = 3, Parent = 2, { T = 8, P = "velocity", S = { Spread = 0.917, Velocity = 1.146 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 42, P = "recoil", S = { Recoil = 0.9, RecoilLateral = 1.026 } } },
        { Tier = 2, Parent = 1, { T = 43, P = "handling", S = { AimTime = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 63, P = "handling", S = { AimTime = 0.75 } }, { T = 64, P = "recoil", S = { Recoil = 0.717, RecoilLateral = 1.181 } } },
    },
}
data.Guns.mdr = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.86, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.952, Velocity = 1.1 } }, { T = 21, P = "rpm", S = { RPM = 1.092 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.5, Wear = 0.75 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.896, RecoilLateral = 0.67 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.7, Wear = 0.821 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.768, RecoilLateral = 0.521 } }, { T = 23, P = "accuracy", S = { Spread = 0.8 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.921 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.846 } }, { T = 7, P = "rpm", S = { RPM = 1.092 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.154 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.226 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.881 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.802 } }, { T = 16, P = "velocity", S = { Spread = 0.929, Velocity = 1.151 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.mdrdrum = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.86, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.952, Velocity = 1.1 } }, { T = 21, P = "rpm", S = { RPM = 1.092 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.5, Wear = 0.75 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.896, RecoilLateral = 0.67 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.7, Wear = 0.821 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.768, RecoilLateral = 0.521 } }, { T = 23, P = "accuracy", S = { Spread = 0.8 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.921 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.846 } }, { T = 7, P = "rpm", S = { RPM = 1.092 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.154 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.2 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.881 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.802 } }, { T = 16, P = "velocity", S = { Spread = 0.929, Velocity = 1.151 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.sa58 = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 11, P = "recoil", S = { Recoil = 0.922, RecoilLateral = 1.008 } }, { T = 50, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.625, Wear = 0.7 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.857, RecoilLateral = 0.921 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.888 } } },
        { Tier = 2, Parent = 1, { T = 41, P = "accuracy", S = { Spread = 0.87 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.857, RecoilLateral = 0.921 } }, { T = 23, P = "accuracy", S = { Spread = 0.797 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 59, P = "reliability", S = { Spread = 0.967, MalfunctionChance = 0.825, Wear = 0.8 } } },
        { Tier = 2, Parent = 1, { T = 60, P = "rpm", S = { RPM = 1.071 } }, { T = 61, P = "velocity", S = { Spread = 0.95, Velocity = 1.119 } } },
        { Tier = 3, Parent = 2, { T = 62, P = "rpm", S = { RPM = 1.114 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimTime = 0.914, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.741 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.7 } }, { T = 16, P = "velocity", S = { Spread = 0.925, Velocity = 1.179 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.scarh = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.056 } } },
        { Tier = 2, Parent = 1, { T = 11, P = "recoil", S = { Recoil = 0.928, RecoilLateral = 1.005 } }, { T = 50, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.625, Wear = 0.625 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.868, RecoilLateral = 0.921 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.897, RecoilLateral = 0.993 } } },
        { Tier = 2, Parent = 1, { T = 41, P = "accuracy", S = { Spread = 0.865 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.868, RecoilLateral = 0.921 } }, { T = 23, P = "accuracy", S = { Spread = 0.789 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 59, P = "reliability", S = { Spread = 0.967, MalfunctionChance = 0.825, Wear = 0.75 } } },
        { Tier = 2, Parent = 1, { T = 60, P = "rpm", S = { RPM = 1.08 } }, { T = 61, P = "velocity", S = { Spread = 0.947, Velocity = 1.138 } } },
        { Tier = 3, Parent = 2, { T = 62, P = "rpm", S = { RPM = 1.128 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimTime = 0.914, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.741 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.7 } }, { T = 16, P = "velocity", S = { Spread = 0.921, Velocity = 1.207 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.bizon = {
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.827, RecoilLateral = 1.023 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.877 } }, { T = 7, P = "rpm", S = { RPM = 1.059 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.118 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.044 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.714 } } },
        { Tier = 3, Parent = 2, { T = 12, P = "accuracy", S = { Spread = 0.794 } }, { T = 29, P = "recoil", S = { Recoil = 0.655, RecoilLateral = 1.057 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.827, RecoilLateral = 1.023 } } },
        { Tier = 2, Parent = 1, { T = 56, P = "handling", S = { AimTime = 0.92 } }, { T = 33, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.571 } } },
        { Tier = 3, Parent = 2, { T = 66, P = "rpm", S = { RPM = 1.118 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 54, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.8, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 67, P = "rpm", S = { RPM = 1.059 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.885 } }, { T = 16, P = "velocity", S = { Spread = 0.946, Velocity = 1.353 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.mp5 = {
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.862 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.877 } }, { T = 7, P = "rpm", S = { RPM = 1.05 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.1 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.038 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.81 } } },
        { Tier = 3, Parent = 2, { T = 12, P = "accuracy", S = { Spread = 0.794 } }, { T = 29, P = "recoil", S = { Recoil = 0.725, RecoilLateral = 1.012 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.862 } } },
        { Tier = 2, Parent = 1, { T = 56, P = "handling", S = { AimTime = 0.92 } }, { T = 33, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.714 } } },
        { Tier = 3, Parent = 2, { T = 66, P = "rpm", S = { RPM = 1.1 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 54, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.8, Wear = 0.905 } } },
        { Tier = 2, Parent = 1, { T = 67, P = "rpm", S = { RPM = 1.05 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.885 } }, { T = 16, P = "velocity", S = { Spread = 0.946, Velocity = 1.3 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.ump45 = {
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.893, RecoilLateral = 0.988 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.871 } }, { T = 7, P = "rpm", S = { RPM = 1.067 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.133 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.81 } } },
        { Tier = 3, Parent = 2, { T = 12, P = "accuracy", S = { Spread = 0.784 } }, { T = 29, P = "recoil", S = { Recoil = 0.786, RecoilLateral = 0.972 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.893, RecoilLateral = 0.988 } } },
        { Tier = 2, Parent = 1, { T = 56, P = "handling", S = { AimTime = 0.92 } }, { T = 33, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.714 } } },
        { Tier = 3, Parent = 2, { T = 66, P = "rpm", S = { RPM = 1.133 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 54, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.8, Wear = 0.905 } } },
        { Tier = 2, Parent = 1, { T = 67, P = "rpm", S = { RPM = 1.067 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.885 } }, { T = 16, P = "velocity", S = { Spread = 0.942, Velocity = 1.421 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.mp9 = {
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.827, RecoilLateral = 1.047 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.871 } }, { T = 7, P = "rpm", S = { RPM = 1.036 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.073 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.027 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.81 } } },
        { Tier = 3, Parent = 2, { T = 12, P = "accuracy", S = { Spread = 0.784 } }, { T = 29, P = "recoil", S = { Recoil = 0.655, RecoilLateral = 1.12 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.827, RecoilLateral = 1.047 } } },
        { Tier = 2, Parent = 1, { T = 56, P = "handling", S = { AimTime = 0.92 } }, { T = 33, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.714 } } },
        { Tier = 3, Parent = 2, { T = 66, P = "rpm", S = { RPM = 1.073 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 54, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.8, Wear = 0.905 } } },
        { Tier = 2, Parent = 1, { T = 67, P = "rpm", S = { RPM = 1.036 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.885 } }, { T = 16, P = "velocity", S = { Spread = 0.942, Velocity = 1.3 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.sr2m = {
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.859, RecoilLateral = 1.008 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.877 } }, { T = 7, P = "rpm", S = { RPM = 1.044 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.089 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.033 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.8 } } },
        { Tier = 3, Parent = 2, { T = 12, P = "accuracy", S = { Spread = 0.794 } }, { T = 29, P = "recoil", S = { Recoil = 0.719, RecoilLateral = 1.02 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.859, RecoilLateral = 1.008 } } },
        { Tier = 2, Parent = 1, { T = 56, P = "handling", S = { AimTime = 0.92 } }, { T = 33, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.7 } } },
        { Tier = 3, Parent = 2, { T = 66, P = "rpm", S = { RPM = 1.089 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 54, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.8, Wear = 0.9 } } },
        { Tier = 2, Parent = 1, { T = 67, P = "rpm", S = { RPM = 1.044 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.885 } }, { T = 16, P = "velocity", S = { Spread = 0.946, Velocity = 1.273 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.vityaz = {
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.862 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.877 } }, { T = 7, P = "rpm", S = { RPM = 1.057 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.114 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.043 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.765 } } },
        { Tier = 3, Parent = 2, { T = 12, P = "accuracy", S = { Spread = 0.794 } }, { T = 29, P = "recoil", S = { Recoil = 0.725, RecoilLateral = 1.012 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.862 } } },
        { Tier = 2, Parent = 1, { T = 56, P = "handling", S = { AimTime = 0.92 } }, { T = 33, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.75, Wear = 0.647 } } },
        { Tier = 3, Parent = 2, { T = 66, P = "rpm", S = { RPM = 1.114 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 54, P = "reliability", S = { Spread = 0.963, MalfunctionChance = 0.8, Wear = 0.882 } } },
        { Tier = 2, Parent = 1, { T = 67, P = "rpm", S = { RPM = 1.057 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.885 } }, { T = 16, P = "velocity", S = { Spread = 0.946, Velocity = 1.316 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.m9a1 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 69, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.847, Wear = 0.864 } }, { T = 70, P = "recoil", S = { Recoil = 0.774, RecoilLateral = 1.154 } } },
        { Tier = 3, Parent = 2, { T = 71, P = "firemode", S = { Recoil = 0.702, RecoilLateral = 1.322 }, F = { "safe", "semi", "auto" } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 72, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 61, P = "velocity", S = { Spread = 0.833, Velocity = 1.197 } }, { T = 73, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.847, Wear = 0.864 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 75, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.929, Wear = 0.912 } } },
        { Tier = 2, Parent = 1, { T = 76, P = "handling", S = { AimTime = 0.7 } }, { T = 77, P = "recoil", S = { Recoil = 0.774, RecoilLateral = 1.154 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 78, P = "accuracy", S = { Spread = 0.848 } } },
        { Tier = 2, Parent = 1, { T = 79, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.847, Wear = 0.864 } } },
    },
}
data.Guns.m1911a1 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 80, P = "velocity", S = { Spread = 0.967, Velocity = 1.288 } }, { T = 81, P = "recoil", S = { Recoil = 0.743, RecoilLateral = 1.077 } } },
        { Tier = 3, Parent = 2, { T = 82, P = "accuracy", S = { Spread = 0.811 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 72, P = "rpm", S = { RPM = 1.081 } } },
        { Tier = 2, Parent = 1, { T = 83, P = "recoil", S = { Recoil = 0.743, RecoilLateral = 1.077 } }, { T = 73, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.786, Wear = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.913, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.797 } }, { T = 77, P = "recoil", S = { Recoil = 0.743, RecoilLateral = 1.077 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.873 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.857, Wear = 0.75 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.m45a1 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 80, P = "velocity", S = { Spread = 0.967, Velocity = 1.3 } }, { T = 81, P = "recoil", S = { Recoil = 0.743, RecoilLateral = 1.077 } } },
        { Tier = 3, Parent = 2, { T = 82, P = "accuracy", S = { Spread = 0.811 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 72, P = "rpm", S = { RPM = 1.081 } } },
        { Tier = 2, Parent = 1, { T = 83, P = "recoil", S = { Recoil = 0.743, RecoilLateral = 1.077 } }, { T = 73, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.786, Wear = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.913, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.797 } }, { T = 77, P = "recoil", S = { Recoil = 0.743, RecoilLateral = 1.077 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.873 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.857, Wear = 0.75 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.deagle = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.048 } } },
        { Tier = 2, Parent = 1, { T = 89, P = "recoil", S = { Recoil = 0.914, RecoilLateral = 1.016 } } },
        { Tier = 3, Parent = 2, { T = 90, P = "accuracy", S = { Spread = 0.836 } }, { T = 91, P = "recoil", S = { Recoil = 0.857, RecoilLateral = 1.028 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.085 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.875, MalfunctionChance = 0.75, Wear = 0.8 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.119 } }, { T = 93, P = "velocity", S = { Spread = 0.94, Velocity = 1.17 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.925, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 76, P = "handling", S = { AimTime = 0.825 } }, { T = 77, P = "recoil", S = { Recoil = 0.914, RecoilLateral = 1.016 } } },
        { Tier = 3, Parent = 2, { T = 94, P = "recoil", S = { Recoil = 0.857, RecoilLateral = 1.028 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.932 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.875, MalfunctionChance = 0.75, Wear = 0.8 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.silverhawk = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.048 } } },
        { Tier = 2, Parent = 1, { T = 89, P = "recoil", S = { Recoil = 0.912, RecoilLateral = 1.015 } } },
        { Tier = 3, Parent = 2, { T = 90, P = "accuracy", S = { Spread = 0.769 } }, { T = 91, P = "recoil", S = { Recoil = 0.853, RecoilLateral = 1.026 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.085 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.875, MalfunctionChance = 0.75, Wear = 0.682 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.119 } }, { T = 93, P = "velocity", S = { Spread = 0.9, Velocity = 1.17 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.925, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 76, P = "handling", S = { AimTime = 0.825 } }, { T = 77, P = "recoil", S = { Recoil = 0.912, RecoilLateral = 1.015 } } },
        { Tier = 3, Parent = 2, { T = 94, P = "recoil", S = { Recoil = 0.853, RecoilLateral = 1.026 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.887 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.875, MalfunctionChance = 0.75, Wear = 0.682 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.fiveseven = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 80, P = "velocity", S = { Spread = 0.958, Velocity = 1.144 } }, { T = 81, P = "recoil", S = { Recoil = 0.4, RecoilLateral = 1.964 } } },
        { Tier = 3, Parent = 2, { T = 82, P = "accuracy", S = { Spread = 0.782 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 72, P = "rpm", S = { RPM = 1.081 } } },
        { Tier = 2, Parent = 1, { T = 83, P = "recoil", S = { Recoil = 0.4, RecoilLateral = 1.964 } }, { T = 73, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.824, Wear = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.908, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.785 } }, { T = 77, P = "recoil", S = { Recoil = 0.4, RecoilLateral = 1.964 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.859 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.882, Wear = 0.75 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.fort12 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 80, P = "velocity", S = { Spread = 0.958, Velocity = 1.106 } }, { T = 81, P = "recoil", S = { Recoil = 0.667, RecoilLateral = 1.096 } } },
        { Tier = 3, Parent = 2, { T = 82, P = "accuracy", S = { Spread = 0.875 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 95, P = "rpm", S = { RPM = 1.048 } }, { T = 73, P = "reliability", S = { Spread = 0.85, MalfunctionChance = 0.733, Wear = 0.8 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.885, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.731 } }, { T = 96, P = "reliability", S = { Spread = 0.85, MalfunctionChance = 0.733, Wear = 0.7 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 78, P = "accuracy", S = { Spread = 0.958 } } },
        { Tier = 2, Parent = 1, { T = 97, P = "accuracy", S = { Spread = 0.917 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.ots33 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.012 } } },
        { Tier = 2, Parent = 1, { T = 80, P = "velocity", S = { Spread = 0.955, Velocity = 1.106 } }, { T = 81, P = "recoil", S = { Recoil = 0.7, RecoilLateral = 1.095 } } },
        { Tier = 3, Parent = 2, { T = 82, P = "accuracy", S = { Spread = 0.864 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 95, P = "rpm", S = { RPM = 1.019 } }, { T = 73, P = "reliability", S = { Spread = 0.85, MalfunctionChance = 0.733, Wear = 0.8 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.891, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.745 } }, { T = 96, P = "reliability", S = { Spread = 0.85, MalfunctionChance = 0.733, Wear = 0.7 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 78, P = "accuracy", S = { Spread = 0.955 } } },
        { Tier = 2, Parent = 1, { T = 97, P = "accuracy", S = { Spread = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.glock17 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 98, P = "velocity", S = { Spread = 0.977, Velocity = 1.103 } }, { T = 81, P = "recoil", S = { Recoil = 0.636, RecoilLateral = 1.347 } } },
        { Tier = 3, Parent = 2, { T = 91, P = "recoil", S = { Recoil = 0.545, RecoilLateral = 1.506 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.049 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.733, Wear = 0.625 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } }, { T = 99, P = "velocity", S = { Velocity = 1.049 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.913, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.797 } }, { T = 77, P = "recoil", S = { Recoil = 0.636, RecoilLateral = 1.347 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.818 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.733, Wear = 0.625 } } },
        { Tier = 3, Parent = 2, { T = 100, P = "handling", S = { AimTime = 0.71 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.glock18c = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.012 } } },
        { Tier = 2, Parent = 1, { T = 98, P = "velocity", S = { Spread = 0.977, Velocity = 1.103 } }, { T = 81, P = "recoil", S = { Recoil = 0.833, RecoilLateral = 1.05 } } },
        { Tier = 3, Parent = 2, { T = 91, P = "recoil", S = { Recoil = 0.792, RecoilLateral = 1.066 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.049 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.733, Wear = 0.7 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.031 } }, { T = 99, P = "velocity", S = { Velocity = 1.049 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.913, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.797 } }, { T = 77, P = "recoil", S = { Recoil = 0.833, RecoilLateral = 1.05 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.818 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.733, Wear = 0.7 } } },
        { Tier = 3, Parent = 2, { T = 100, P = "handling", S = { AimTime = 0.71 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.cz75b = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 98, P = "velocity", S = { Spread = 0.981, Velocity = 1.1 } }, { T = 81, P = "recoil", S = { Recoil = 0.778, RecoilLateral = 1.108 } } },
        { Tier = 3, Parent = 2, { T = 91, P = "recoil", S = { Recoil = 0.722, RecoilLateral = 1.146 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.047 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.733, Wear = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } }, { T = 99, P = "velocity", S = { Velocity = 1.047 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.913, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.797 } }, { T = 77, P = "recoil", S = { Recoil = 0.778, RecoilLateral = 1.108 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.833 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.9, MalfunctionChance = 0.733, Wear = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 100, P = "handling", S = { AimTime = 0.71 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.pb = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 101, P = "reliability", S = { Spread = 0.67, MalfunctionChance = 0.706, Wear = 0.5 } }, { T = 81, P = "recoil", S = { Recoil = 0.722, RecoilLateral = 1.096 } } },
        { Tier = 3, Parent = 2, { T = 102, P = "velocity", S = { Spread = 0.96, Velocity = 1.134 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 103, P = "recoil", S = { Recoil = 0.889, RecoilLateral = 0.984 } } },
        { Tier = 2, Parent = 1, { T = 104, P = "recoil", S = { Recoil = 0.722, RecoilLateral = 1.096 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.887, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.736 } } },
        { Tier = 3, Parent = 2, { T = 105, P = "accuracy", S = { Spread = 0.892 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 78, P = "accuracy", S = { Spread = 0.96 } } },
        { Tier = 2, Parent = 1, { T = 106, P = "accuracy", S = { Spread = 0.932 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.pm = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 80, P = "velocity", S = { Spread = 0.98, Velocity = 1.098 } }, { T = 81, P = "recoil", S = { Recoil = 0.75, RecoilLateral = 1.077 } } },
        { Tier = 3, Parent = 2, { T = 107, P = "rpm", S = { RPM = 1.081 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.048 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.85, MalfunctionChance = 0.714, Wear = 0.5 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.9, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.767 } }, { T = 77, P = "recoil", S = { Recoil = 0.75, RecoilLateral = 1.077 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 78, P = "accuracy", S = { Spread = 0.87 } } },
        { Tier = 2, Parent = 1, { T = 106, P = "accuracy", S = { Spread = 0.833 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.apb = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.014 } } },
        { Tier = 2, Parent = 1, { T = 80, P = "velocity", S = { Spread = 0.977, Velocity = 1.091 } }, { T = 81, P = "recoil", S = { Recoil = 0.818, RecoilLateral = 1.019 } } },
        { Tier = 3, Parent = 2, { T = 107, P = "rpm", S = { RPM = 1.036 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.044 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.85, MalfunctionChance = 0.714, Wear = 0.659 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.9, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.767 } }, { T = 77, P = "recoil", S = { Recoil = 0.818, RecoilLateral = 1.019 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 78, P = "accuracy", S = { Spread = 0.862 } } },
        { Tier = 2, Parent = 1, { T = 106, P = "accuracy", S = { Spread = 0.82 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.p220 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 101, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.786, Wear = 0.88 } }, { T = 108, P = "velocity", S = { Spread = 0.952, Velocity = 1.103 } } },
        { Tier = 3, Parent = 2, { T = 109, P = "firemode", S = { Recoil = 0.719, RecoilLateral = 0.944 }, F = { "safe", "semi", "burst" } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Spread = 0.976, Velocity = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.786, Wear = 0.84 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } }, { T = 99, P = "velocity", S = { Spread = 0.929, Velocity = 1.182 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.903, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.774 } }, { T = 77, P = "recoil", S = { Recoil = 0.719, RecoilLateral = 0.944 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 78, P = "accuracy", S = { Spread = 0.837 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.786, Wear = 0.76 } } },
        { Tier = 3, Parent = 2, { T = 110, P = "rpm", S = { RPM = 1.097 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.p220r = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 101, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.786, Wear = 0.88 } }, { T = 108, P = "velocity", S = { Spread = 0.952, Velocity = 1.103 } } },
        { Tier = 3, Parent = 2, { T = 109, P = "firemode", S = { Recoil = 0.719, RecoilLateral = 0.944 }, F = { "safe", "semi", "burst" } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Spread = 0.976, Velocity = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.786, Wear = 0.84 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } }, { T = 99, P = "velocity", S = { Spread = 0.929, Velocity = 1.182 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.903, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.774 } }, { T = 77, P = "recoil", S = { Recoil = 0.719, RecoilLateral = 0.944 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 78, P = "accuracy", S = { Spread = 0.837 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.786, Wear = 0.76 } } },
        { Tier = 3, Parent = 2, { T = 110, P = "rpm", S = { RPM = 1.097 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.sr1mp = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 80, P = "velocity", S = { Spread = 0.967, Velocity = 1.172 } }, { T = 81, P = "recoil", S = { Recoil = 0.719, RecoilLateral = 1.113 } } },
        { Tier = 3, Parent = 2, { T = 82, P = "accuracy", S = { Spread = 0.811 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 72, P = "rpm", S = { RPM = 1.081 } } },
        { Tier = 2, Parent = 1, { T = 83, P = "recoil", S = { Recoil = 0.719, RecoilLateral = 1.113 } }, { T = 73, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.786, Wear = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.913, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.797 } }, { T = 77, P = "recoil", S = { Recoil = 0.719, RecoilLateral = 1.113 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.873 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.857, Wear = 0.75 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.tt33 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 80, P = "velocity", S = { Spread = 0.967, Velocity = 1.179 } }, { T = 81, P = "recoil", S = { Recoil = 0.719, RecoilLateral = 1.113 } } },
        { Tier = 3, Parent = 2, { T = 82, P = "accuracy", S = { Spread = 0.811 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 72, P = "rpm", S = { RPM = 1.081 } } },
        { Tier = 2, Parent = 1, { T = 83, P = "recoil", S = { Recoil = 0.719, RecoilLateral = 1.113 } }, { T = 73, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.75, Wear = 0.643 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.913, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.797 } }, { T = 77, P = "recoil", S = { Recoil = 0.719, RecoilLateral = 1.113 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.873 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.833, Wear = 0.643 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.usp45 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 89, P = "recoil", S = { Recoil = 0.833, RecoilLateral = 1.029 } }, { T = 108, P = "velocity", S = { Spread = 0.974, Velocity = 1.215 } } },
        { Tier = 3, Parent = 2, { T = 71, P = "recoil", S = { Recoil = 0.767, RecoilLateral = 1.165 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.107 } } },
        { Tier = 2, Parent = 1, { T = 95, P = "rpm", S = { RPM = 1.048 } }, { T = 73, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.727, Wear = 0.8 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 111, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.818, Wear = 0.9 } } },
        { Tier = 2, Parent = 1, { T = 76, P = "handling", S = { AimTime = 0.726 } }, { T = 77, P = "recoil", S = { Recoil = 0.833, RecoilLateral = 1.029 } } },
        { Tier = 3, Parent = 2, { T = 94, P = "recoil", S = { Recoil = 0.7, RecoilLateral = 1.122 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.842 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.727, Wear = 0.8 } } },
        { Tier = 3, Parent = 2, { T = 112, P = "accuracy", S = { Spread = 0.794 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.fnx45 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 89, P = "recoil", S = { Recoil = 0.833, RecoilLateral = 1.029 } }, { T = 108, P = "velocity", S = { Spread = 0.971, Velocity = 1.212 } } },
        { Tier = 3, Parent = 2, { T = 71, P = "recoil", S = { Recoil = 0.767, RecoilLateral = 1.165 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.106 } } },
        { Tier = 2, Parent = 1, { T = 95, P = "rpm", S = { RPM = 1.048 } }, { T = 73, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.727, Wear = 0.8 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 111, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.818, Wear = 0.9 } } },
        { Tier = 2, Parent = 1, { T = 76, P = "handling", S = { AimTime = 0.7 } }, { T = 77, P = "recoil", S = { Recoil = 0.833, RecoilLateral = 1.029 } } },
        { Tier = 3, Parent = 2, { T = 94, P = "recoil", S = { Recoil = 0.7, RecoilLateral = 1.122 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.833 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.925, MalfunctionChance = 0.727, Wear = 0.8 } } },
        { Tier = 3, Parent = 2, { T = 112, P = "accuracy", S = { Spread = 0.778 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.p99 = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.032 } } },
        { Tier = 2, Parent = 1, { T = 89, P = "recoil", S = { Recoil = 0.8, RecoilLateral = 1.161 } }, { T = 108, P = "velocity", S = { Spread = 0.952, Velocity = 1.099 } } },
        { Tier = 3, Parent = 2, { T = 109, P = "firemode", S = { Recoil = 0.6, RecoilLateral = 1.429 }, F = { "safe", "burst" } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.048 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.905, MalfunctionChance = 0.75, Wear = 0.8 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.081 } }, { T = 93, P = "velocity", S = { Velocity = 1.2 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 111, P = "reliability", S = { Spread = 0.905, MalfunctionChance = 0.833, Wear = 0.9 } } },
        { Tier = 2, Parent = 1, { T = 76, P = "handling", S = { AimTime = 0.7 } }, { T = 77, P = "recoil", S = { Recoil = 0.8, RecoilLateral = 1.161 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.819 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.905, MalfunctionChance = 0.75, Wear = 0.8 } } },
    },
}
data.Guns.ragingbull = {
    {
        { Tier = 1, Parent = 0, { T = 68, P = "rpm", S = { RPM = 1.065 } } },
        { Tier = 2, Parent = 1, { T = 89, P = "recoil", S = { Recoil = 0.912, RecoilLateral = 1.015 } } },
        { Tier = 3, Parent = 2, { T = 90, P = "accuracy", S = { Spread = 0.836 } }, { T = 91, P = "recoil", S = { Recoil = 0.853, RecoilLateral = 1.026 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 92, P = "velocity", S = { Velocity = 1.079 } } },
        { Tier = 2, Parent = 1, { T = 73, P = "reliability", S = { Spread = 0.875, MalfunctionChance = 0.2, Wear = 0.65 } } },
        { Tier = 3, Parent = 2, { T = 74, P = "rpm", S = { RPM = 1.161 } }, { T = 93, P = "velocity", S = { Spread = 0.94, Velocity = 1.158 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 84, P = "weight", S = { AimTime = 0.925, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 76, P = "handling", S = { AimTime = 0.825 } }, { T = 77, P = "recoil", S = { Recoil = 0.912, RecoilLateral = 1.015 } } },
        { Tier = 3, Parent = 2, { T = 94, P = "recoil", S = { Recoil = 0.853, RecoilLateral = 1.026 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 86, P = "accuracy", S = { Spread = 0.932 } } },
        { Tier = 2, Parent = 1, { T = 87, P = "reliability", S = { Spread = 0.875, MalfunctionChance = 0.2, Wear = 0.65 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 88, P = "ammo", M = 4 } },
    },
}
data.Guns.sks = {
    {
        { Tier = 1, Parent = 0, { T = 113, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 2, Parent = 1, { T = 114, P = "accuracy", S = { Spread = 0.766 } }, { T = 115, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.967, Velocity = 1.339 } }, { T = 117, P = "rpm", S = { RPM = 1.082 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.885, MalfunctionChance = 0.873, Wear = 0.5 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.781, RecoilLateral = 1.243 } }, { T = 120, P = "accuracy", S = { Spread = 0.745 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.814, RecoilLateral = 1.196 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 3, Parent = 2, { T = 123, P = "recoil", S = { Recoil = 0.708, RecoilLateral = 1.366 } } },
    },
}
data.Guns.svd = {
    {
        { Tier = 1, Parent = 0, { T = 113, P = "handling", S = { AimTime = 0.909 } } },
        { Tier = 2, Parent = 1, { T = 114, P = "accuracy", S = { Spread = 0.598 } }, { T = 115, P = "handling", S = { AimTime = 0.909 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.938, Velocity = 1.3 } }, { T = 117, P = "rpm", S = { RPM = 1.156 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.88, MalfunctionChance = 0.873, Wear = 0.5 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.907, RecoilLateral = 1.071 } }, { T = 120, P = "accuracy", S = { Spread = 0.58 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.919, RecoilLateral = 1.061 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.909 } } },
        { Tier = 3, Parent = 2, { T = 123, P = "recoil", S = { Recoil = 0.876, RecoilLateral = 1.104 } } },
    },
}
data.Guns.svds = {
    {
        { Tier = 1, Parent = 0, { T = 113, P = "handling", S = { AimTime = 0.909 } } },
        { Tier = 2, Parent = 1, { T = 114, P = "accuracy", S = { Spread = 0.546 } }, { T = 115, P = "handling", S = { AimTime = 0.909 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.929, Velocity = 1.3 } }, { T = 117, P = "rpm", S = { RPM = 1.125 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.88, MalfunctionChance = 0.873, Wear = 0.5 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.896, RecoilLateral = 1.079 } }, { T = 120, P = "accuracy", S = { Spread = 0.53 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.91, RecoilLateral = 1.067 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.909 } } },
        { Tier = 3, Parent = 2, { T = 123, P = "recoil", S = { Recoil = 0.862, RecoilLateral = 1.116 } } },
    },
}
data.Guns.svu = {
    {
        { Tier = 1, Parent = 0, { T = 124, P = "accuracy", S = { Spread = 0.909 } } },
        { Tier = 2, Parent = 1, { T = 125, P = "reliability", S = { Spread = 0.92, MalfunctionChance = 0.846, Wear = 0.864 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.864, Velocity = 1.3 } }, { T = 126, P = "accuracy", S = { Spread = 0.669 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.92, MalfunctionChance = 0.923, Wear = 0.841 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.889, RecoilLateral = 1.081 } }, { T = 127, P = "reliability", S = { Spread = 0.92, MalfunctionChance = 0.846, Wear = 0.795 } } },
        { Tier = 3, Parent = 2, { T = 124, P = "accuracy", S = { Spread = 0.636 } }, { T = 128, P = "rpm", S = { RPM = 1.227 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.927, RecoilLateral = 1.042 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.756 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 5 } },
    },
}
data.Guns.svua = {
    {
        { Tier = 1, Parent = 0, { T = 124, P = "accuracy", S = { Spread = 0.889 } } },
        { Tier = 2, Parent = 1, { T = 125, P = "reliability", S = { Spread = 0.92, MalfunctionChance = 0.846, Wear = 0.864 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.833, Velocity = 1.3 } }, { T = 126, P = "accuracy", S = { Spread = 0.613 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.92, MalfunctionChance = 0.923, Wear = 0.841 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.877, RecoilLateral = 1.093 } }, { T = 127, P = "reliability", S = { Spread = 0.92, MalfunctionChance = 0.846, Wear = 0.795 } } },
        { Tier = 3, Parent = 2, { T = 124, P = "accuracy", S = { Spread = 0.556 } }, { T = 128, P = "rpm", S = { RPM = 1.106 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.919, RecoilLateral = 1.047 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.756 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 5 } },
    },
}
data.Guns.vpo101 = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.13 } } },
        { Tier = 2, Parent = 1, { T = 11, P = "recoil", S = { Recoil = 0.976, RecoilLateral = 0.965 } }, { T = 50, P = "reliability", S = { Spread = 0.885, MalfunctionChance = 0.625, Wear = 0.667 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.955, RecoilLateral = 0.864 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.965, RecoilLateral = 0.937 } } },
        { Tier = 2, Parent = 1, { T = 41, P = "accuracy", S = { Spread = 0.833 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.955, RecoilLateral = 0.864 } }, { T = 23, P = "accuracy", S = { Spread = 0.737 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 59, P = "reliability", S = { Spread = 0.962, MalfunctionChance = 0.825, Wear = 0.778 } } },
        { Tier = 2, Parent = 1, { T = 60, P = "rpm", S = { RPM = 1.185 } }, { T = 61, P = "velocity", S = { Spread = 0.933, Velocity = 1.113 } } },
        { Tier = 3, Parent = 2, { T = 62, P = "rpm", S = { RPM = 1.296 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimTime = 0.914, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.741 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.7 } }, { T = 16, P = "velocity", S = { Spread = 0.9, Velocity = 1.17 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.vss = {
    {
        { Tier = 1, Parent = 0, { T = 37, P = "reliability", S = { Spread = 0.94, MalfunctionChance = 0.8, Wear = 0.8 } } },
        { Tier = 2, Parent = 1, { T = 18, P = "recoil", S = { Recoil = 0.859, RecoilLateral = 1.03 } }, { T = 65, P = "velocity", S = { Spread = 0.923, Velocity = 1.103 } } },
        { Tier = 3, Parent = 2, { T = 30, P = "handling", S = { AimTime = 0.754 } }, { T = 23, P = "accuracy", S = { Spread = 0.745 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 5, P = "velocity", S = { Velocity = 1.053 } } },
        { Tier = 2, Parent = 1, { T = 40, P = "reliability", S = { Spread = 0.94, MalfunctionChance = 0.6, Wear = 0.743 } }, { T = 6, P = "accuracy", S = { Spread = 0.817 } } },
        { Tier = 3, Parent = 2, { T = 8, P = "velocity", S = { Spread = 0.923, Velocity = 1.152 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 42, P = "recoil", S = { Recoil = 0.917, RecoilLateral = 1.007 } } },
        { Tier = 2, Parent = 1, { T = 43, P = "handling", S = { AimTime = 0.754 } } },
        { Tier = 3, Parent = 2, { T = 63, P = "handling", S = { AimTime = 0.754 } }, { T = 64, P = "recoil", S = { Recoil = 0.764, RecoilLateral = 1.108 } } },
    },
}
data.Guns.vssm = {
    {
        { Tier = 1, Parent = 0, { T = 37, P = "reliability", S = { Spread = 0.94, MalfunctionChance = 0.75, Wear = 0.696 } } },
        { Tier = 2, Parent = 1, { T = 18, P = "recoil", S = { Recoil = 0.795, RecoilLateral = 1.086 } }, { T = 65, P = "velocity", S = { Spread = 0.909, Velocity = 1.103 } } },
        { Tier = 3, Parent = 2, { T = 30, P = "handling", S = { AimTime = 0.75 } }, { T = 23, P = "accuracy", S = { Spread = 0.709 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 5, P = "velocity", S = { Velocity = 1.053 } } },
        { Tier = 2, Parent = 1, { T = 40, P = "reliability", S = { Spread = 0.94, MalfunctionChance = 0.5, Wear = 0.609 } }, { T = 6, P = "accuracy", S = { Spread = 0.795 } } },
        { Tier = 3, Parent = 2, { T = 8, P = "velocity", S = { Spread = 0.909, Velocity = 1.152 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 42, P = "recoil", S = { Recoil = 0.877, RecoilLateral = 1.036 } } },
        { Tier = 2, Parent = 1, { T = 43, P = "handling", S = { AimTime = 0.75 } } },
        { Tier = 3, Parent = 2, { T = 63, P = "handling", S = { AimTime = 0.75 } }, { T = 64, P = "recoil", S = { Recoil = 0.652, RecoilLateral = 1.254 } } },
    },
}
data.Guns.awm = {
    {
        { Tier = 1, Parent = 0, { T = 113, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 2, Parent = 1, { T = 114, P = "accuracy", S = { Spread = 0.65 } }, { T = 115, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.95, Velocity = 1.266 } }, { T = 123, P = "recoil", S = { Recoil = 0.91, RecoilLateral = 1.077 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.88, MalfunctionChance = 0.873, Wear = 0.6 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.933, RecoilLateral = 1.055 } }, { T = 120, P = "accuracy", S = { Spread = 0.65 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.953, RecoilLateral = 1.037 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 3, Parent = 2, { T = 123, P = "recoil", S = { Recoil = 0.907, RecoilLateral = 1.076 } } },
    },
}
data.Guns.dvl10 = {
    {
        { Tier = 1, Parent = 0, { T = 113, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 2, Parent = 1, { T = 114, P = "accuracy", S = { Spread = 0.643 } }, { T = 115, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.95, Velocity = 1.498 } }, { T = 123, P = "recoil", S = { Recoil = 0.891, RecoilLateral = 1.095 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.864, MalfunctionChance = 0.873, Wear = 0.6 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.918, RecoilLateral = 1.068 } }, { T = 120, P = "accuracy", S = { Spread = 0.643 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.942, RecoilLateral = 1.046 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 3, Parent = 2, { T = 123, P = "recoil", S = { Recoil = 0.887, RecoilLateral = 1.094 } } },
    },
}
data.Guns.m700 = {
    {
        { Tier = 1, Parent = 0, { T = 113, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 2, Parent = 1, { T = 114, P = "accuracy", S = { Spread = 0.648 } }, { T = 115, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.95, Velocity = 1.259 } }, { T = 123, P = "recoil", S = { Recoil = 0.897, RecoilLateral = 1.088 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.875, MalfunctionChance = 0.873, Wear = 0.6 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.923, RecoilLateral = 1.063 } }, { T = 120, P = "accuracy", S = { Spread = 0.648 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.945, RecoilLateral = 1.043 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 3, Parent = 2, { T = 123, P = "recoil", S = { Recoil = 0.893, RecoilLateral = 1.088 } } },
    },
}
data.Guns.mosin = {
    {
        { Tier = 1, Parent = 0, { T = 113, P = "handling", S = { AimTime = 0.854 } } },
        { Tier = 2, Parent = 1, { T = 114, P = "accuracy", S = { Spread = 0.645 } }, { T = 115, P = "handling", S = { AimTime = 0.854 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.95, Velocity = 1.361 } }, { T = 123, P = "recoil", S = { Recoil = 0.914, RecoilLateral = 1.07 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.87, MalfunctionChance = 0.873, Wear = 0.5 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.936, RecoilLateral = 1.05 } }, { T = 120, P = "accuracy", S = { Spread = 0.645 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.955, RecoilLateral = 1.034 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.854 } } },
        { Tier = 3, Parent = 2, { T = 123, P = "recoil", S = { Recoil = 0.911, RecoilLateral = 1.069 } } },
    },
}
data.Guns.sv98 = {
    {
        { Tier = 1, Parent = 0, { T = 113, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 2, Parent = 1, { T = 114, P = "accuracy", S = { Spread = 0.527 } }, { T = 115, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.929, Velocity = 1.306 } }, { T = 123, P = "recoil", S = { Recoil = 0.91, RecoilLateral = 1.074 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.87, MalfunctionChance = 0.873, Wear = 0.5 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.933, RecoilLateral = 1.053 } }, { T = 120, P = "accuracy", S = { Spread = 0.527 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.952, RecoilLateral = 1.036 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.889 } } },
        { Tier = 3, Parent = 2, { T = 123, P = "recoil", S = { Recoil = 0.907, RecoilLateral = 1.073 } } },
    },
}
data.Guns.sv98m = {
    {
        { Tier = 1, Parent = 0, { T = 113, P = "handling", S = { AimTime = 0.875 } } },
        { Tier = 2, Parent = 1, { T = 114, P = "accuracy", S = { Spread = 0.367 } }, { T = 115, P = "handling", S = { AimTime = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 116, P = "velocity", S = { Spread = 0.9, Velocity = 1.29 } }, { T = 123, P = "recoil", S = { Recoil = 0.905, RecoilLateral = 1.078 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 118, P = "reliability", S = { Spread = 0.864, MalfunctionChance = 0.86, Wear = 0.5 } } },
        { Tier = 2, Parent = 1, { T = 119, P = "recoil", S = { Recoil = 0.929, RecoilLateral = 1.055 } }, { T = 120, P = "accuracy", S = { Spread = 0.367 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 121, P = "recoil", S = { Recoil = 0.95, RecoilLateral = 1.037 } } },
        { Tier = 2, Parent = 1, { T = 122, P = "handling", S = { AimTime = 0.875 } } },
        { Tier = 3, Parent = 2, { T = 123, P = "recoil", S = { Recoil = 0.901, RecoilLateral = 1.076 } } },
    },
}
data.Guns.mg36 = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.825, Wear = 0.846 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.933, Velocity = 1.099 } }, { T = 21, P = "rpm", S = { RPM = 1.08 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.375, Wear = 0.731 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.867, RecoilLateral = 0.538 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.625, Wear = 0.808 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.705, RecoilLateral = 0.567 } }, { T = 23, P = "accuracy", S = { Spread = 0.736 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.914 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.8 } }, { T = 7, P = "rpm", S = { RPM = 1.08 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.133 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.194 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.871 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.784 } }, { T = 16, P = "velocity", S = { Spread = 0.9, Velocity = 1.149 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.m249 = {
    {
        { Tier = 1, Parent = 0, { T = 9, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.533, Wear = 0.882 } } },
        { Tier = 2, Parent = 1, { T = 10, P = "velocity", S = { Spread = 0.957, Velocity = 1.105 } }, { T = 21, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 22, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.2, Wear = 0.794 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.874, RecoilLateral = 0.534 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.96, MalfunctionChance = 0.2, Wear = 0.853 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.716, RecoilLateral = 0.559 } }, { T = 23, P = "accuracy", S = { Spread = 0.814 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 19, P = "handling", S = { AimTime = 0.935 } } },
        { Tier = 2, Parent = 1, { T = 6, P = "accuracy", S = { Spread = 0.856 } }, { T = 7, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 24, P = "rpm", S = { RPM = 1.125 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 13, P = "weight", S = { AimMoveSpeed = 1.103 } } },
        { Tier = 2, Parent = 1, { T = 14, P = "handling", S = { AimTime = 0.903 } } },
        { Tier = 3, Parent = 2, { T = 15, P = "handling", S = { AimTime = 0.838 } }, { T = 16, P = "velocity", S = { Spread = 0.935, Velocity = 1.158 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 25, P = "ammo", M = 10 } },
    },
}
data.Guns.pkm = {
    {
        { Tier = 1, Parent = 0, { T = 129, P = "reliability", S = { Spread = 0.955, MalfunctionChance = 0.467, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 130, P = "recoil", S = { Recoil = 0.878, RecoilLateral = 1.087 } }, { T = 131, P = "velocity", S = { Spread = 0.957, Velocity = 1.321 } } },
        { Tier = 3, Parent = 2, { T = 132, P = "rpm", S = { RPM = 1.133 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 133, P = "recoil", S = { Recoil = 0.918, RecoilLateral = 1.064 } } },
        { Tier = 2, Parent = 1, { T = 134, P = "recoil", S = { Recoil = 0.95 } } },
        { Tier = 3, Parent = 2, { T = 135, P = "handling", S = { AimTime = 0.935 } }, { T = 136, P = "rpm", S = { RPM = 1.133 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 137, P = "reliability", S = { Spread = 0.955, MalfunctionChance = 0.467, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 138, P = "reliability", S = { Spread = 0.955, MalfunctionChance = 0.2, Wear = 0.786 } }, { T = 139, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 140, P = "accuracy", S = { Spread = 0.82 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 141, P = "accuracy", S = { Spread = 0.883 } } },
        { Tier = 2, Parent = 1, { T = 142, P = "handling", S = { AimTime = 0.935 } } },
        { Tier = 3, Parent = 2, { T = 143, P = "recoil", S = { Recoil = 0.818, RecoilLateral = 1.139 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 144, P = "ammo", M = 100 } },
    },
}
data.Guns.pkmvist = {
    {
        { Tier = 1, Parent = 0, { T = 129, P = "reliability", S = { Spread = 0.955, MalfunctionChance = 0.467, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 130, P = "recoil", S = { Recoil = 0.883, RecoilLateral = 1.078 } }, { T = 131, P = "velocity", S = { Spread = 0.957, Velocity = 1.321 } } },
        { Tier = 3, Parent = 2, { T = 132, P = "rpm", S = { RPM = 1.114 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 133, P = "recoil", S = { Recoil = 0.929, RecoilLateral = 1.051 } } },
        { Tier = 2, Parent = 1, { T = 134, P = "recoil", S = { Recoil = 0.966, RecoilLateral = 0.985 } } },
        { Tier = 3, Parent = 2, { T = 135, P = "handling", S = { AimTime = 0.935 } }, { T = 136, P = "rpm", S = { RPM = 1.114 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 137, P = "reliability", S = { Spread = 0.955, MalfunctionChance = 0.467, Wear = 0.857 } } },
        { Tier = 2, Parent = 1, { T = 138, P = "reliability", S = { Spread = 0.955, MalfunctionChance = 0.2, Wear = 0.786 } }, { T = 139, P = "rpm", S = { RPM = 1.064 } } },
        { Tier = 3, Parent = 2, { T = 140, P = "accuracy", S = { Spread = 0.82 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 141, P = "accuracy", S = { Spread = 0.883 } } },
        { Tier = 2, Parent = 1, { T = 142, P = "handling", S = { AimTime = 0.935 } } },
        { Tier = 3, Parent = 2, { T = 143, P = "recoil", S = { Recoil = 0.813, RecoilLateral = 1.14 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 144, P = "ammo", M = 100 } },
    },
}
data.Guns.rpk = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.923 } }, { T = 28, P = "recoil", S = { Recoil = 0.864, RecoilLateral = 1.041 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.8, RecoilLateral = 1.109 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.938, RecoilLateral = 1.008 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.846 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.8, RecoilLateral = 1.109 } }, { T = 30, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.92, RecoilLateral = 1.028 } } },
        { Tier = 2, Parent = 1, { T = 32, P = "rpm", S = { RPM = 1.075 } }, { T = 33, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.769 } } },
        { Tier = 3, Parent = 2, { T = 34, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.92, RecoilLateral = 1.028 } } },
        { Tier = 2, Parent = 1, { T = 7, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.133 } } },
    },
}
data.Guns.rpk16 = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.043 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.923 } }, { T = 28, P = "recoil", S = { Recoil = 0.852, RecoilLateral = 0.975 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.786, RecoilLateral = 1.028 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.932, RecoilLateral = 0.974 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.846 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.786, RecoilLateral = 1.028 } }, { T = 30, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.914, RecoilLateral = 0.993 } } },
        { Tier = 2, Parent = 1, { T = 32, P = "rpm", S = { RPM = 1.064 } }, { T = 33, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.769 } } },
        { Tier = 3, Parent = 2, { T = 34, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.914, RecoilLateral = 0.993 } } },
        { Tier = 2, Parent = 1, { T = 7, P = "rpm", S = { RPM = 1.064 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.114 } } },
    },
}
data.Guns.rpk74 = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.05 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.923 } }, { T = 28, P = "recoil", S = { Recoil = 0.852, RecoilLateral = 1.038 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.786, RecoilLateral = 1.105 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.932, RecoilLateral = 1.005 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.846 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.786, RecoilLateral = 1.105 } }, { T = 30, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.914, RecoilLateral = 1.025 } } },
        { Tier = 2, Parent = 1, { T = 32, P = "rpm", S = { RPM = 1.075 } }, { T = 33, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.769 } } },
        { Tier = 3, Parent = 2, { T = 34, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.914, RecoilLateral = 1.025 } } },
        { Tier = 2, Parent = 1, { T = 7, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.133 } } },
    },
}
data.Guns.rpk74p = {
    {
        { Tier = 1, Parent = 0, { T = 26, P = "rpm", S = { RPM = 1.046 } } },
        { Tier = 2, Parent = 1, { T = 27, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.923 } }, { T = 28, P = "recoil", S = { Recoil = 0.852, RecoilLateral = 1.022 } } },
        { Tier = 3, Parent = 2, { T = 29, P = "recoil", S = { Recoil = 0.786, RecoilLateral = 1.086 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 1, P = "recoil", S = { Recoil = 0.932 } } },
        { Tier = 2, Parent = 1, { T = 2, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.846 } } },
        { Tier = 3, Parent = 2, { T = 18, P = "recoil", S = { Recoil = 0.786, RecoilLateral = 1.086 } }, { T = 30, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 31, P = "recoil", S = { Recoil = 0.914, RecoilLateral = 1.017 } } },
        { Tier = 2, Parent = 1, { T = 32, P = "rpm", S = { RPM = 1.069 } }, { T = 33, P = "reliability", S = { Spread = 0.933, MalfunctionChance = 0.767, Wear = 0.769 } } },
        { Tier = 3, Parent = 2, { T = 34, P = "handling", S = { AimTime = 0.909 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 35, P = "recoil", S = { Recoil = 0.914, RecoilLateral = 1.017 } } },
        { Tier = 2, Parent = 1, { T = 7, P = "rpm", S = { RPM = 1.069 } } },
        { Tier = 3, Parent = 2, { T = 36, P = "rpm", S = { RPM = 1.123 } } },
    },
}
data.Guns.b725 = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.6, Wear = 0.778 } } },
        { Tier = 2, Parent = 1, { T = 146, P = "velocity", S = { Velocity = 1.126 } }, { T = 147, P = "recoil", S = { Recoil = 0.756, RecoilLateral = 1.191 } } },
        { Tier = 3, Parent = 2, { T = 148, P = "handling", S = { AimTime = 0.917 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 149, P = "weight", S = { AimTime = 0.958, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 150, P = "handling", S = { AimTime = 0.917 } }, { T = 151, P = "recoil", S = { Recoil = 0.756, RecoilLateral = 1.191 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.6, Wear = 0.778 } } },
        { Tier = 2, Parent = 1, { T = 153, P = "recoil", S = { Recoil = 0.756, RecoilLateral = 1.191 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.3, Wear = 0.778 } }, { T = 155, P = "velocity", S = { Velocity = 1.171 } } },
    },
}
data.Guns.toz66s = {
    {
        { Tier = 1, Parent = 0, { T = 156, P = "reliability", S = { MalfunctionChance = 0.65, Wear = 0.792 } } },
        { Tier = 2, Parent = 1, { T = 157, P = "accuracy", S = { Spread = 0.855 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 158, P = "weight", S = { AimTime = 0.947, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.894 } }, { T = 77, P = "recoil", S = { Recoil = 0.788, RecoilLateral = 0.847 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 159, P = "reliability", S = { MalfunctionChance = 0.65, Wear = 0.708 } } },
        { Tier = 2, Parent = 1, { T = 153, P = "recoil", S = { Recoil = 0.788, RecoilLateral = 0.847 } } },
    },
}
data.Guns.toz66 = {
    {
        { Tier = 1, Parent = 0, { T = 156, P = "reliability", S = { MalfunctionChance = 0.65, Wear = 0.792 } } },
        { Tier = 2, Parent = 1, { T = 157, P = "accuracy", S = { Spread = 0.758 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 158, P = "weight", S = { AimTime = 0.966, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.932 } }, { T = 77, P = "recoil", S = { Recoil = 0.774, RecoilLateral = 0.795 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 159, P = "reliability", S = { MalfunctionChance = 0.65, Wear = 0.708 } } },
        { Tier = 2, Parent = 1, { T = 153, P = "recoil", S = { Recoil = 0.774, RecoilLateral = 0.795 } } },
    },
}
data.Guns.mp43s = {
    {
        { Tier = 1, Parent = 0, { T = 156, P = "reliability", S = { MalfunctionChance = 0.65, Wear = 0.762 } } },
        { Tier = 2, Parent = 1, { T = 157, P = "accuracy", S = { Spread = 0.855 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 158, P = "weight", S = { AimTime = 0.947, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.894 } }, { T = 77, P = "recoil", S = { Recoil = 0.788, RecoilLateral = 0.847 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 159, P = "reliability", S = { MalfunctionChance = 0.65, Wear = 0.667 } } },
        { Tier = 2, Parent = 1, { T = 153, P = "recoil", S = { Recoil = 0.788, RecoilLateral = 0.847 } } },
    },
}
data.Guns.mp43 = {
    {
        { Tier = 1, Parent = 0, { T = 156, P = "reliability", S = { MalfunctionChance = 0.65, Wear = 0.762 } } },
        { Tier = 2, Parent = 1, { T = 157, P = "accuracy", S = { Spread = 0.774 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 158, P = "weight", S = { AimTime = 0.966, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.932 } }, { T = 77, P = "recoil", S = { Recoil = 0.774, RecoilLateral = 0.795 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 159, P = "reliability", S = { MalfunctionChance = 0.65, Wear = 0.667 } } },
        { Tier = 2, Parent = 1, { T = 153, P = "recoil", S = { Recoil = 0.774, RecoilLateral = 0.795 } } },
    },
}
data.Guns.toz34 = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.8, Wear = 0.84 } } },
        { Tier = 2, Parent = 1, { T = 146, P = "velocity", S = { Velocity = 1.124 } }, { T = 147, P = "recoil", S = { Recoil = 0.781, RecoilLateral = 1.182 } } },
        { Tier = 3, Parent = 2, { T = 148, P = "handling", S = { AimTime = 0.917 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 149, P = "weight", S = { AimTime = 0.958, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 150, P = "handling", S = { AimTime = 0.917 } }, { T = 151, P = "recoil", S = { Recoil = 0.781, RecoilLateral = 1.182 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.8, Wear = 0.84 } } },
        { Tier = 2, Parent = 1, { T = 153, P = "recoil", S = { Recoil = 0.781, RecoilLateral = 1.182 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.65, Wear = 0.84 } }, { T = 155, P = "velocity", S = { Velocity = 1.168 } } },
    },
}
data.Guns.toz34h = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.8, Wear = 0.84 } } },
        { Tier = 2, Parent = 1, { T = 146, P = "velocity", S = { Velocity = 1.124 } }, { T = 147, P = "recoil", S = { Recoil = 0.735, RecoilLateral = 1.242 } } },
        { Tier = 3, Parent = 2, { T = 148, P = "handling", S = { AimTime = 0.944 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 149, P = "weight", S = { AimTime = 0.972, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 150, P = "handling", S = { AimTime = 0.944 } }, { T = 151, P = "recoil", S = { Recoil = 0.735, RecoilLateral = 1.242 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.8, Wear = 0.84 } } },
        { Tier = 2, Parent = 1, { T = 153, P = "recoil", S = { Recoil = 0.735, RecoilLateral = 1.242 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.65, Wear = 0.84 } }, { T = 155, P = "velocity", S = { Velocity = 1.168 } } },
    },
}
data.Guns.mts255 = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.905, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 160, P = "velocity", S = { Spread = 0.97, Velocity = 1.215 } }, { T = 147, P = "recoil", S = { Recoil = 0.874, RecoilLateral = 1.012 } } },
        { Tier = 3, Parent = 2, { T = 161, P = "accuracy", S = { Spread = 0.862 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 162, P = "weight", S = { AimTime = 0.927, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.781 } }, { T = 163, P = "reliability", S = { MalfunctionChance = 0.851, Wear = 0.85 } } },
        { Tier = 3, Parent = 2, { T = 164, P = "recoil", S = { Recoil = 0.761, RecoilLateral = 1.061 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.905, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 165, P = "accuracy", S = { Spread = 0.906 } }, { T = 153, P = "recoil", S = { Recoil = 0.874, RecoilLateral = 1.012 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.811, Wear = 0.8 } }, { T = 166, P = "rpm", S = { RPM = 1.129 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 167, P = "ammo", M = 2 } },
    },
}
data.Guns.mp133 = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.905, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 160, P = "velocity", S = { Spread = 0.97, Velocity = 1.226 } }, { T = 147, P = "recoil", S = { Recoil = 0.874, RecoilLateral = 1.012 } } },
        { Tier = 3, Parent = 2, { T = 161, P = "accuracy", S = { Spread = 0.862 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 162, P = "weight", S = { AimTime = 0.927, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.781 } }, { T = 163, P = "reliability", S = { MalfunctionChance = 0.851, Wear = 0.85 } } },
        { Tier = 3, Parent = 2, { T = 164, P = "recoil", S = { Recoil = 0.761, RecoilLateral = 1.061 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.905, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 165, P = "accuracy", S = { Spread = 0.906 } }, { T = 153, P = "recoil", S = { Recoil = 0.874, RecoilLateral = 1.012 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.811, Wear = 0.8 } }, { T = 166, P = "rpm", S = { RPM = 1.272 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 167, P = "ammo", M = 2 } },
    },
}
data.Guns.mp153 = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.905, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 160, P = "velocity", S = { Spread = 0.967, Velocity = 1.188 } }, { T = 168, P = "reliability", S = { MalfunctionChance = 0.851, Wear = 0.85 } } },
        { Tier = 3, Parent = 2, { T = 161, P = "accuracy", S = { Spread = 0.82 } }, { T = 169, P = "rpm", S = { RPM = 1.133 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 162, P = "weight", S = { AimTime = 0.927, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.781 } }, { T = 77, P = "recoil", S = { Recoil = 0.733, RecoilLateral = 0.708 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.905, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 165, P = "accuracy", S = { Spread = 0.917 } }, { T = 170, P = "rpm", S = { RPM = 1.08 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.811, Wear = 0.8 } }, { T = 171, P = "recoil", S = { Recoil = 0.524, RecoilLateral = 0.764 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 167, P = "ammo", M = 2 } },
    },
}
data.Guns.protecta = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.926, Wear = 0.86 } } },
        { Tier = 2, Parent = 1, { T = 160, P = "velocity", S = { Spread = 0.967, Velocity = 1.133 } }, { T = 168, P = "reliability", S = { MalfunctionChance = 0.851, Wear = 0.8 } } },
        { Tier = 3, Parent = 2, { T = 172, P = "recoil", S = { Recoil = 0.817, RecoilLateral = 0.939 } }, { T = 169, P = "rpm", S = { RPM = 1.114 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 173, P = "recoil", S = { Recoil = 0.935, RecoilLateral = 0.981 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.806 } }, { T = 77, P = "recoil", S = { Recoil = 0.895, RecoilLateral = 0.968 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.894, Wear = 0.86 } } },
        { Tier = 2, Parent = 1, { T = 153, P = "recoil", S = { Recoil = 0.895, RecoilLateral = 0.968 } }, { T = 174, P = "rpm", S = { RPM = 1.068 } } },
        { Tier = 3, Parent = 2, { T = 175, P = "accuracy", S = { Spread = 0.774 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 176, P = "recoil", S = { Recoil = 0.935, RecoilLateral = 0.981 } } },
        { Tier = 2, Parent = 1, { T = 177, P = "rpm", S = { RPM = 1.068 } } },
    },
}
data.Guns.saiga12k = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.883, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 160, P = "velocity", S = { Spread = 0.971, Velocity = 1.224 } }, { T = 168, P = "reliability", S = { MalfunctionChance = 0.817, Wear = 0.85 } } },
        { Tier = 3, Parent = 2, { T = 161, P = "accuracy", S = { Spread = 0.833 } }, { T = 169, P = "rpm", S = { RPM = 1.107 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 162, P = "weight", S = { AimTime = 0.923, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.769 } }, { T = 77, P = "recoil", S = { Recoil = 0.729, RecoilLateral = 0.685 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.883, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 165, P = "accuracy", S = { Spread = 0.926 } }, { T = 170, P = "rpm", S = { RPM = 1.064 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.767, Wear = 0.8 } }, { T = 171, P = "recoil", S = { Recoil = 0.518, RecoilLateral = 0.772 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 167, P = "ammo", M = 2 } },
    },
}
data.Guns.saiga12m = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.883, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 160, P = "velocity", S = { Spread = 0.967, Velocity = 1.224 } }, { T = 168, P = "reliability", S = { MalfunctionChance = 0.817, Wear = 0.85 } } },
        { Tier = 3, Parent = 2, { T = 161, P = "accuracy", S = { Spread = 0.82 } }, { T = 169, P = "rpm", S = { RPM = 1.094 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 162, P = "weight", S = { AimTime = 0.923, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.769 } }, { T = 77, P = "recoil", S = { Recoil = 0.714, RecoilLateral = 0.623 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.883, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 165, P = "accuracy", S = { Spread = 0.917 } }, { T = 170, P = "rpm", S = { RPM = 1.056 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.767, Wear = 0.8 } }, { T = 171, P = "recoil", S = { Recoil = 0.49, RecoilLateral = 0.816 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 167, P = "ammo", M = 2 } },
    },
}
data.Guns.spas12 = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.93, Wear = 0.906 } } },
        { Tier = 2, Parent = 1, { T = 160, P = "velocity", S = { Spread = 0.966, Velocity = 1.198 } }, { T = 168, P = "reliability", S = { MalfunctionChance = 0.89, Wear = 0.813 } } },
        { Tier = 3, Parent = 2, { T = 161, P = "accuracy", S = { Spread = 0.817 } }, { T = 169, P = "rpm", S = { RPM = 1.12 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 162, P = "weight", S = { AimTime = 0.93, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.79 } }, { T = 77, P = "recoil", S = { Recoil = 0.718, RecoilLateral = 0.667 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.93, Wear = 0.906 } } },
        { Tier = 2, Parent = 1, { T = 165, P = "accuracy", S = { Spread = 0.914 } }, { T = 170, P = "rpm", S = { RPM = 1.072 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.86, Wear = 0.75 } }, { T = 171, P = "recoil", S = { Recoil = 0.496, RecoilLateral = 0.806 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 167, P = "ammo", M = 2 } },
    },
}
data.Guns.m1014 = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.93, Wear = 0.906 } } },
        { Tier = 2, Parent = 1, { T = 160, P = "velocity", S = { Spread = 0.964, Velocity = 1.198 } }, { T = 168, P = "reliability", S = { MalfunctionChance = 0.89, Wear = 0.813 } } },
        { Tier = 3, Parent = 2, { T = 161, P = "accuracy", S = { Spread = 0.812 } }, { T = 169, P = "rpm", S = { RPM = 1.125 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 162, P = "weight", S = { AimTime = 0.93, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.79 } }, { T = 77, P = "recoil", S = { Recoil = 0.718, RecoilLateral = 0.667 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.93, Wear = 0.906 } } },
        { Tier = 2, Parent = 1, { T = 165, P = "accuracy", S = { Spread = 0.911 } }, { T = 170, P = "rpm", S = { RPM = 1.075 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.86, Wear = 0.75 } }, { T = 171, P = "recoil", S = { Recoil = 0.496, RecoilLateral = 0.806 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 167, P = "ammo", M = 2 } },
    },
}
data.Guns.m590 = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.905, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 160, P = "velocity", S = { Spread = 0.967, Velocity = 1.189 } }, { T = 147, P = "recoil", S = { Recoil = 0.874, RecoilLateral = 1.012 } } },
        { Tier = 3, Parent = 2, { T = 161, P = "accuracy", S = { Spread = 0.852 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 162, P = "weight", S = { AimTime = 0.927, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.781 } }, { T = 163, P = "reliability", S = { MalfunctionChance = 0.851, Wear = 0.85 } } },
        { Tier = 3, Parent = 2, { T = 164, P = "recoil", S = { Recoil = 0.761, RecoilLateral = 1.061 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.905, Wear = 0.925 } } },
        { Tier = 2, Parent = 1, { T = 165, P = "accuracy", S = { Spread = 0.9 } }, { T = 153, P = "recoil", S = { Recoil = 0.874, RecoilLateral = 1.012 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.811, Wear = 0.8 } }, { T = 166, P = "rpm", S = { RPM = 1.272 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 167, P = "ammo", M = 2 } },
    },
}
data.Guns.m870 = {
    {
        { Tier = 1, Parent = 0, { T = 145, P = "reliability", S = { MalfunctionChance = 0.905, Wear = 0.917 } } },
        { Tier = 2, Parent = 1, { T = 160, P = "velocity", S = { Spread = 0.963, Velocity = 1.175 } }, { T = 147, P = "recoil", S = { Recoil = 0.871, RecoilLateral = 1.011 } } },
        { Tier = 3, Parent = 2, { T = 161, P = "accuracy", S = { Spread = 0.839 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 162, P = "weight", S = { AimTime = 0.927, AimMoveSpeed = 1.25 } } },
        { Tier = 2, Parent = 1, { T = 85, P = "handling", S = { AimTime = 0.781 } }, { T = 163, P = "reliability", S = { MalfunctionChance = 0.851, Wear = 0.833 } } },
        { Tier = 3, Parent = 2, { T = 164, P = "recoil", S = { Recoil = 0.754, RecoilLateral = 1.061 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 152, P = "reliability", S = { MalfunctionChance = 0.905, Wear = 0.917 } } },
        { Tier = 2, Parent = 1, { T = 165, P = "accuracy", S = { Spread = 0.893 } }, { T = 153, P = "recoil", S = { Recoil = 0.871, RecoilLateral = 1.011 } } },
        { Tier = 3, Parent = 2, { T = 154, P = "reliability", S = { MalfunctionChance = 0.811, Wear = 0.778 } }, { T = 166, P = "rpm", S = { RPM = 1.267 } } },
    },
    {
        { Tier = 1, Parent = 0, { T = 167, P = "ammo", M = 2 } },
    },
}
