-- ===================================================================
--  Health app / تطبيق الصحة
-- ===================================================================

Config.Health = {
    Enabled = true,

    Identifier = 'pixelgov-health',
    AppName = 'Health',
    Description = 'Emergency, insurance, bills, appointments and medical records',
    DefaultApp = true,
    Size = 52000,
    FixBlur = false,

    Jobs = { ['ambulance'] = true },            -- Jobs that see the staff panel
    PhoneCompany = 'ambulance',                 -- lb-phone company for the "call EMS" button
    PointsMetaKey = 'ambulancepoints',          -- false to hide points

    -- true = feature visible / false = hidden from the app and blocked on the server
    Features = {
        HealthStatus = true,        -- health ring, armor, bleeding (client integration)
        BodyMap = true,             -- injured body parts (client integration)
        SOS = true,                 -- send ambulance request
        CallEMS = true,             -- direct call button
        Insurance = true,           -- server integration: GetInsurance / BuyInsurance
        Bills = true,               -- server integration: GetDebt / PayDebt
        TreatmentCost = true,       -- server integration: GetTreatmentCost
        Beds = true,                -- server integration: GetFreeBeds
        Appointments = true,
        MedicalID = true,
        Hospitals = true,
        History = true,             -- server integration: GetHistory / AddHistory

        StaffPanel = true,
        StaffCalls = true,
        StaffAppointments = true,
        StaffList = true,
        PatientFile = true,
        PatientNotes = true,
        Points = true,
        DutyProgress = true,        -- server integration: GetDutyProgress
    },

    SOS = {
        Cooldown = 60,
        ExpireMinutes = 25,
        MaxLength = 250,
        Blip = { sprite = 153, colour = 1, scale = 1.0 },
        ExternalDispatch = 'none',              -- 'none' | 'lb-tablet' | 'cd_dispatch' | 'custom' (Integrations.Health.Dispatch)
        Code = '10-52',
    },

    -- Server events that mean "this player was revived" (closes their open request)
    -- The handler receives (patientSource)
    ReviveEvents = {
        'PixelGovApps:server:PatientRevived',
        'pixel-healthapp:server:PatientRevived',
    },

    EmergencyTypes = {
        { id = 'injury',      icon = 'fa-user-injured',    label = { ar = 'إصابة',          en = 'Injury' } },
        { id = 'unconscious', icon = 'fa-bed-pulse',       label = { ar = 'شخص فاقد الوعي', en = 'Unconscious' } },
        { id = 'accident',    icon = 'fa-car-burst',       label = { ar = 'حادث مروري',     en = 'Car accident' } },
        { id = 'shooting',    icon = 'fa-person-rifle',    label = { ar = 'إطلاق نار',      en = 'Shooting' } },
        { id = 'fire',        icon = 'fa-fire',            label = { ar = 'حريق',           en = 'Fire' } },
        { id = 'other',       icon = 'fa-circle-question', label = { ar = 'حالة أخرى',      en = 'Other' } },
    },

    AppointmentReasons = {
        { id = 'checkup',  label = { ar = 'فحص عام',          en = 'General checkup' } },
        { id = 'followup', label = { ar = 'متابعة إصابة',     en = 'Injury follow-up' } },
        { id = 'fitness',  label = { ar = 'فحص لياقة / رخصة', en = 'Fitness / license exam' } },
        { id = 'report',   label = { ar = 'تقرير طبي',        en = 'Medical report' } },
        { id = 'vaccine',  label = { ar = 'تطعيم',            en = 'Vaccination' } },
        { id = 'consult',  label = { ar = 'استشارة',          en = 'Consultation' } },
        { id = 'other',    label = { ar = 'أخرى',             en = 'Other' } },
    },
    MaxActiveAppointments = 2,

    Hospitals = {
        { coords = vector3(-930.17, -761.74, 18.05), icon = 'fa-hospital', label = { ar = 'مستشفى لوس سانتوس الطبي', en = 'Los Santos Medical Center' } },
    },

    BloodTypes = { 'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-' },
    AllowBloodTypeEdit = false,
}
