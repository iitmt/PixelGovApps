-- ===================================================================
--  Police app / تطبيق الشرطة
-- ===================================================================

Config.Police = {
    Enabled = true,

    Identifier = 'pixelgov-police',
    AppName = 'Police',
    Description = '911 reports, citizen records, BOLO and licenses',
    DefaultApp = true,
    Size = 46000,
    FixBlur = false,

    -- Law enforcement jobs + their points metadata key (false = no points)
    Jobs = {
        ['police']  = { points = 'policepoints',  label = { ar = 'الشرطة',  en = 'Police' } },
        ['sheriff'] = { points = 'sheriffpoints', label = { ar = 'الشريف',  en = 'Sheriff' } },
        ['fbi']     = { points = 'fbipoints',     label = { ar = 'المباحث', en = 'FBI' } },
    },
    PhoneCompany = 'police',
    RecordMinGrade = 0,                         -- min grade to add records

    Features = {
        Report911 = true,
        Anonymous = true,
        CallPolice = true,
        Services = true,            -- citizen services status (meta key StopServices)
        CriminalRecord = true,      -- meta key CriminalRecord
        Jail = true,                -- meta key Jail
        Licenses = true,            -- meta key Licenses
        Vehicles = true,            -- owned vehicles + flagged status
        MyRecords = true,           -- warnings/citations the citizen can see
        Stations = true,

        StaffPanel = true,          -- MDT tab
        StaffCalls = true,
        Lookup = true,              -- search citizens
        Records = true,             -- add/delete records on citizens
        ManageServices = true,      -- suspend/activate citizen services
        Bolo = true,                -- plate lookup / flag / unflag
        Units = true,
        Points = true,
    },

    Report = {
        Cooldown = 60,
        ExpireMinutes = 30,
        MaxLength = 250,
        Blip = { sprite = 526, colour = 3, scale = 1.0 },
        ExternalDispatch = 'none',              -- 'none' | 'lb-tablet' | 'cd_dispatch' | 'custom'
        Code = '10-30',
    },

    ReportTypes = {
        { id = 'robbery',    icon = 'fa-sack-dollar',          label = { ar = 'سرقة',          en = 'Robbery' } },
        { id = 'shooting',   icon = 'fa-person-rifle',         label = { ar = 'إطلاق نار',     en = 'Shots fired' } },
        { id = 'assault',    icon = 'fa-hand-fist',            label = { ar = 'اعتداء',        en = 'Assault' } },
        { id = 'theft',      icon = 'fa-car-tunnel',           label = { ar = 'سرقة مركبة',    en = 'Vehicle theft' } },
        { id = 'suspicious', icon = 'fa-user-secret',          label = { ar = 'اشتباه',        en = 'Suspicious' } },
        { id = 'traffic',    icon = 'fa-car-burst',            label = { ar = 'مخالفة مرورية', en = 'Traffic' } },
        { id = 'threat',     icon = 'fa-triangle-exclamation', label = { ar = 'تهديد',         en = 'Threat' } },
        { id = 'noise',      icon = 'fa-volume-high',          label = { ar = 'إزعاج',         en = 'Disturbance' } },
        { id = 'other',      icon = 'fa-circle-question',      label = { ar = 'أخرى',          en = 'Other' } },
    },

    RecordTypes = {
        { id = 'note',    icon = 'fa-note-sticky',          label = { ar = 'ملاحظة', en = 'Note' },     citizenVisible = false },
        { id = 'warning', icon = 'fa-triangle-exclamation', label = { ar = 'إنذار',  en = 'Warning' },  citizenVisible = true },
        { id = 'fine',    icon = 'fa-receipt',              label = { ar = 'مخالفة', en = 'Citation' }, citizenVisible = true },
        { id = 'arrest',  icon = 'fa-handcuffs',            label = { ar = 'قبض',    en = 'Arrest' },   citizenVisible = true },
        { id = 'wanted',  icon = 'fa-bullseye',             label = { ar = 'مطلوب',  en = 'Wanted' },   citizenVisible = false },
    },

    -- Licenses shown in the app (key inside the Licenses metadata table)
    Licenses = {
        { key = 'driver',   icon = 'fa-id-card',         label = { ar = 'رخصة قيادة',  en = 'Driver license' } },
        { key = 'weapon',   icon = 'fa-gun',             label = { ar = 'رخصة سلاح',   en = 'Weapon license' } },
        { key = 'business', icon = 'fa-briefcase',       label = { ar = 'سجل تجاري',   en = 'Business license' } },
        { key = 'hunt',     icon = 'fa-crosshairs',      label = { ar = 'رخصة صيد',    en = 'Hunting license' } },
        { key = 'tmt',      icon = 'fa-scale-balanced',  label = { ar = 'رخصة محاماة', en = 'Law license' } },
    },

    Stations = {
        { coords = vector3(440.62, -982.88, 30.70),  icon = 'fa-building-shield', label = { ar = 'مركز الشرطة',     en = 'Police Station' } },
        { coords = vector3(1830.27, 3670.77, 34.06), icon = 'fa-star',            label = { ar = 'مركز شريف ساندي', en = 'Sandy Sheriff' } },
        { coords = vector3(90.48, -742.30, 45.77),   icon = 'fa-user-secret',     label = { ar = 'مقر المباحث',     en = 'FBI Office' } },
        { coords = vector3(1845.90, 2585.87, 45.67), icon = 'fa-dungeon',         label = { ar = 'السجن',           en = 'Prison' } },
    },
}
