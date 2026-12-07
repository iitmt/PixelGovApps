Config = {}

-- ===================================================================
--  PixelGovApps - General settings / الإعدادات العامة
-- ===================================================================

Config.DefaultLocale = 'ar'        -- Fallback language when phone language is not supported: 'ar' | 'en'
Config.Developer = 'Pixel RP'      -- Shown in the LB Phone app store
Config.Debug = false

-- Player metadata keys (QBCore metadata)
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
