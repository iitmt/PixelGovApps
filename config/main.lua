Config = {}

-- ===================================================================
--  PixelGovApps - General settings / الإعدادات العامة
-- ===================================================================

Config.Framework = 'auto'          -- 'auto' | 'qb' | 'qbx' | 'esx'
Config.Inventory = 'auto'          -- 'auto' | 'ox_inventory' | 'framework'
Config.DefaultLocale = 'ar'        -- Fallback language when phone language is not supported: 'ar' | 'en'
Config.Developer = 'Pixel RP'      -- Shown in the LB Phone app store
Config.Debug = false

-- ESX has no duty system by default
-- 'always' = every player with the job counts as on duty
-- 'prefix' = jobs that start with OffDutyPrefix are off duty (e.g. offpolice)
Config.ESX = {
    DutyMode = 'always',
    OffDutyPrefix = 'off',
}

-- Player metadata keys (QB / QBX / ESX metadata)
Config.MetaKeys = {
    StopServices = 'isstopservices',
    CriminalRecord = 'criminalrecord',
    Jail = 'injail',
    Licenses = 'licences',
    Callsign = 'callsign',
    BloodType = 'bloodtype',
}

-- Database tables used by the apps (created automatically)
Config.Tables = {
    HealthHistory = 'pixelhealth_history',
    MedicalID = 'pixelhealth_medicalid',
    Appointments = 'pixelhealth_appointments',
    PoliceRecords = 'pixelpolice_records',
    Bolos = 'pixelgov_bolos',
    Cases = 'pixeldoj_cases',
    CaseNotes = 'pixeldoj_case_notes',
}
