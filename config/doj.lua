-- ===================================================================
--  DOJ app / تطبيق العدل
-- ===================================================================

Config.DOJ = {
    Enabled = true,

    Identifier = 'pixelgov-doj',
    AppName = 'DOJ',
    Description = 'Find a lawyer, file cases and follow them',
    DefaultApp = true,
    Size = 38000,
    FixBlur = false,

    Jobs = { ['doj'] = true },                  -- Lawyer jobs

    -- Where cases are stored
    -- 'auto'     = PixelDoj if it is running, otherwise builtin
    -- 'builtin'  = PixelGovApps handles cases itself (same tables as PixelDoj)
    -- 'PixelDoj' = use PixelDoj exports
    CaseProvider = 'auto',

    CaseCooldown = 60,
    MaxActiveCases = 3,
    ListOnlyOnDuty = false,                     -- lawyers list shows only on-duty lawyers
    LawLicenseKey = 'tmt',                      -- key in Licenses metadata (false to hide)

    Features = {
        Lawyers = true,
        CallLawyer = true,
        FileCase = true,
        MyCases = true,
        CaseNotes = true,
        CancelCase = true,
        Services = true,            -- citizen sees his services status
        LawLicense = true,
        Places = true,

        StaffPanel = true,          -- Office tab
        AcceptCases = true,
        CloseCases = true,
        Colleagues = true,
        Duty = true,                -- duty switch in the app
    },

    CaseCategories = {
        { id = 'criminal', icon = 'fa-handcuffs',       label = { ar = 'جنائية',  en = 'Criminal' } },
        { id = 'civil',    icon = 'fa-people-arrows',   label = { ar = 'مدنية',   en = 'Civil' } },
        { id = 'traffic',  icon = 'fa-car-burst',       label = { ar = 'مرورية',  en = 'Traffic' } },
        { id = 'property', icon = 'fa-house-chimney',   label = { ar = 'عقارية',  en = 'Property' } },
        { id = 'business', icon = 'fa-briefcase',       label = { ar = 'تجارية',  en = 'Business' } },
        { id = 'appeal',   icon = 'fa-gavel',           label = { ar = 'استئناف', en = 'Appeal' } },
        { id = 'other',    icon = 'fa-circle-question', label = { ar = 'أخرى',    en = 'Other' } },
    },

    Places = {
        { coords = vector3(-436.04, 1097.93, 329.79), icon = 'fa-landmark', label = { ar = 'المحكمة / البلدية', en = 'City Hall / Court' } },
    },
}
