const I18N = {
    ar: {
        brand: 'الأمن العام',
        loading: 'جاري التحميل...',
        tab_home: 'الرئيسية', tab_report: 'بلاغ 911', tab_me: 'ملفي', tab_mdt: 'MDT',
        title_home: 'الرئيسية', title_report: 'بلاغ 911', title_me: 'ملفي الأمني', title_mdt: 'نظام الشرطة',
        morning: 'صباح الخير', evening: 'مساء الخير',
        officers_online: '%{n} ضابط متواجد الآن', no_officers: 'لا يوجد ضباط متواجدين',
        report_911: 'بلاغ للشرطة 911',
        services: 'الخدمات الحكومية', services_ok: 'مفعّلة', services_stopped: 'موقوفة',
        jail: 'السجن', jail_months: '%{n} شهر', not_jailed: 'لا يوجد',
        record: 'السجل الجنائي', has_record: 'يوجد سجل', clean: 'نظيف',
        licenses: 'الرخص', licenses_count: '%{a} من %{b}',
        flagged_warn: 'عندك %{n} مركبة مطلوبة أمنياً',
        stations: 'المراكز الأمنية',
        your_location: 'موقعك الحالي',
        call_on_way: 'الشرطة في الطريق إليك', call_pending: 'بلاغك قيد الانتظار',
        officer: 'الضابط: %{name}', call_no: 'بلاغ #%{id}',
        call: 'اتصال', cancel_report: 'إلغاء البلاغ', cancel_report_q: 'متأكد تبي تلغي البلاغ؟',
        case_type: 'نوع البلاغ', description: 'الوصف', location: 'الموقع',
        stay_safe: 'ابق في مكان آمن، الضابط يشوف موقعك على الخريطة',
        whats_happening: 'وش اللي صاير؟',
        report_online: '%{n} ضابط متواجد وبيوصله بلاغك فوراً', report_offline: 'ما فيه ضباط حالياً، بيتم حفظ بلاغك',
        report_desc: 'تفاصيل البلاغ', report_ph: 'مثال: شخص مسلح قدام البنك، لابس أسود...',
        anonymous: 'بلاغ مجهول الهوية', anonymous_sub: 'ما بيظهر اسمك ورقمك للضابط',
        send_report: 'إرسال البلاغ', wait_s: 'انتظر %{n} ث',
        call_direct: 'اتصال مباشر بالشرطة', share_note: 'بيتم مشاركة موقعك مع الشرطة',
        pick_type: 'اختر نوع البلاغ',
        profile: 'البيانات الشخصية', name: 'الاسم', citizen_id: 'رقم الهوية', birthdate: 'تاريخ الميلاد', phone: 'الجوال', job: 'الوظيفة',
        gender: 'الجنس', male: 'ذكر', female: 'أنثى', nationality: 'الجنسية', blood: 'فصيلة الدم',
        record_since: 'منذ %{d}',
        my_vehicles: 'مركباتي', no_vehicles: 'ما عندك مركبات مسجلة',
        st_out: 'خارج القراج', st_garage: 'بالقراج', st_impound: 'بالحجز', st_unknown: 'غير معروف',
        flagged: 'مطلوبة', my_records: 'سجلاتي', no_records: 'ما عليك أي سجلات',
        on_duty: 'على رأس العمل', off_duty: 'خارج الدوام', points: '%{n} نقطة', callsign: 'النداء: %{c}',
        tab_calls: 'البلاغات', tab_lookup: 'بحث', tab_bolo: 'BOLO', tab_units: 'الوحدات',
        no_calls: 'لا يوجد بلاغات حالياً', new: 'جديد', responding: 'مستجيب', units: '%{n} وحدة',
        respond: 'استجابة', file: 'الملف', finish: 'إنهاء', finish_call: 'إنهاء البلاغ', finish_call_q: 'تأكيد إنهاء وإغلاق البلاغ؟',
        anon: 'مجهول',
        search_ph: 'الاسم أو رقم الهوية', search: 'بحث', no_results: 'ما فيه نتائج', online: 'متصل', offline: 'غير متصل',
        search_hint: 'ابحث عن مواطن بالاسم أو رقم الهوية',
        citizen_file: 'ملف المواطن', actions: 'إجراءات',
        stop_services: 'إيقاف الخدمات', activate_services: 'تفعيل الخدمات',
        stop_q: 'إيقاف الخدمات الحكومية لـ %{n}؟', activate_q: 'تفعيل الخدمات الحكومية لـ %{n}؟',
        add_record: 'إضافة سجل', record_type: 'نوع السجل', record_details: 'التفاصيل', record_ph: 'وش صار، المكان، المخالفة...',
        save: 'حفظ', delete: 'حذف', delete_q: 'حذف هذا السجل؟', records: 'السجلات', by: 'بواسطة %{n}',
        vehicles: 'المركبات',
        plate_lookup: 'استعلام لوحة', plate_ph: 'رقم اللوحة', lookup: 'استعلام',
        owner: 'المالك', model: 'الموديل', status: 'الحالة', reason: 'السبب',
        flag_vehicle: 'تعميم مركبة', flag_reason_ph: 'سبب التعميم', flag: 'تعميم', unflag: 'إلغاء التعميم',
        unflag_q: 'إلغاء تعميم اللوحة %{p}؟', active_bolos: 'التعاميم النشطة', no_bolos: 'لا يوجد تعاميم',
        not_flagged: 'غير مطلوبة',
        no_units: 'لا يوجد وحدات متواجدة',
        confirm: 'تأكيد', cancel: 'إلغاء', close: 'إغلاق', you: 'أنت', required: 'هذا الحقل مطلوب',
        new_call_toast: 'بلاغ جديد #%{id} · %{type}',
        load_fail: 'تعذر تحميل البيانات', conn_fail: 'تعذر الاتصال',
        now: 'الآن', ago_m: 'قبل %{n} د', ago_h: 'قبل %{n} س', ago_d: 'قبل %{n} يوم',
        msg: {
            feature_disabled: 'هذه الخدمة غير متاحة',
            no_player: 'لا يوجد لاعب', server_error: 'صار خطأ، حاول مرة ثانية',
            report_wait: 'انتظر %{s} ثانية قبل بلاغ جديد', report_open: 'عندك بلاغ مفتوح، ألغه أول', report_desc: 'اكتب تفاصيل البلاغ',
            report_sent: 'تم إرسال البلاغ للشرطة', report_sent_none: 'تم إرسال البلاغ، ما فيه ضباط حالياً',
            no_open_call: 'ما عندك بلاغ مفتوح', call_cancelled: 'تم إلغاء البلاغ',
            not_leo: 'لست من القطاع العسكري', must_duty: 'لازم تكون مسجل دخول بالدوام',
            call_missing: 'البلاغ غير موجود', already_responding: 'أنت مستجيب لهذا البلاغ',
            call_accepted: 'تمت الاستجابة للبلاغ', call_closed: 'تم إغلاق البلاغ', call_not_yours: 'ما أنت مستجيب لهذا البلاغ',
            search_short: 'اكتب حرفين على الأقل', citizen_missing: 'المواطن غير موجود',
            no_permission: 'ما عندك صلاحية', record_empty: 'اكتب تفاصيل السجل', record_added: 'تمت إضافة السجل',
            record_missing: 'السجل غير موجود', record_deleted: 'تم حذف السجل',
            not_online: 'المواطن لازم يكون متصل', services_stopped: 'تم إيقاف خدمات المواطن', services_activated: 'تم تفعيل خدمات المواطن',
            bad_plate: 'رقم لوحة غير صحيح', bad_reason: 'اكتب سبب التعميم', not_owned: 'اللوحة غير مسجلة باسم أحد',
            flagged: 'تم تعميم اللوحة %{plate}', unflagged: 'تم إلغاء تعميم %{plate}', not_flagged: 'اللوحة غير معممة',
            plate_missing: 'ما فيه مركبة باللوحة %{plate}',
            cu_accepted: 'الضابط %{name} استلم بلاغك وهو بالطريق', cu_closed: 'تم إغلاق البلاغ', cu_cancelled: 'تم إلغاء البلاغ',
            cu_closed_staff: 'تم إنهاء البلاغ من الشرطة', cu_expired: 'انتهت صلاحية البلاغ', cu_left: 'غادر المبلغ', done_demo: 'تم',
        },
    },
    en: {
        brand: 'Public Safety',
        loading: 'Loading...',
        tab_home: 'Home', tab_report: '911', tab_me: 'My file', tab_mdt: 'MDT',
        title_home: 'Home', title_report: 'Report 911', title_me: 'My Record', title_mdt: 'Police MDT',
        morning: 'Good morning', evening: 'Good evening',
        officers_online: '%{n} officers on duty', no_officers: 'No officers on duty',
        report_911: 'Report to 911',
        services: 'Government services', services_ok: 'Active', services_stopped: 'Suspended',
        jail: 'Jail', jail_months: '%{n} months', not_jailed: 'None',
        record: 'Criminal record', has_record: 'On file', clean: 'Clean',
        licenses: 'Licenses', licenses_count: '%{a} of %{b}',
        flagged_warn: '%{n} of your vehicles are flagged',
        stations: 'Stations',
        your_location: 'Your location',
        call_on_way: 'Police are on the way', call_pending: 'Your report is pending',
        officer: 'Officer: %{name}', call_no: 'Report #%{id}',
        call: 'Call', cancel_report: 'Cancel report', cancel_report_q: 'Cancel your report?',
        case_type: 'Type', description: 'Description', location: 'Location',
        stay_safe: 'Stay somewhere safe, the officer can see your location',
        whats_happening: "What's happening?",
        report_online: '%{n} officers on duty will get your report instantly', report_offline: 'No officers on duty, your report will be saved',
        report_desc: 'Report details', report_ph: 'e.g. Armed man outside the bank, wearing black...',
        anonymous: 'Anonymous report', anonymous_sub: "Officers won't see your name or number",
        send_report: 'Send report', wait_s: 'Wait %{n}s',
        call_direct: 'Call police directly', share_note: 'Your location will be shared with police',
        pick_type: 'Pick a report type',
        profile: 'Personal details', name: 'Name', citizen_id: 'Citizen ID', birthdate: 'Date of birth', phone: 'Phone', job: 'Job',
        gender: 'Gender', male: 'Male', female: 'Female', nationality: 'Nationality', blood: 'Blood type',
        record_since: 'Since %{d}',
        my_vehicles: 'My vehicles', no_vehicles: 'No registered vehicles',
        st_out: 'Out', st_garage: 'Garaged', st_impound: 'Impounded', st_unknown: 'Unknown',
        flagged: 'Flagged', my_records: 'My records', no_records: 'No records on file',
        on_duty: 'On duty', off_duty: 'Off duty', points: '%{n} points', callsign: 'Callsign: %{c}',
        tab_calls: 'Calls', tab_lookup: 'Lookup', tab_bolo: 'BOLO', tab_units: 'Units',
        no_calls: 'No active calls', new: 'New', responding: 'Responding', units: '%{n} units',
        respond: 'Respond', file: 'File', finish: 'Close', finish_call: 'Close call', finish_call_q: 'Close this call?',
        anon: 'Anonymous',
        search_ph: 'Name or citizen ID', search: 'Search', no_results: 'No results', online: 'Online', offline: 'Offline',
        search_hint: 'Search a citizen by name or citizen ID',
        citizen_file: 'Citizen file', actions: 'Actions',
        stop_services: 'Suspend services', activate_services: 'Activate services',
        stop_q: 'Suspend government services for %{n}?', activate_q: 'Activate government services for %{n}?',
        add_record: 'Add record', record_type: 'Record type', record_details: 'Details', record_ph: 'What happened, where, the offence...',
        save: 'Save', delete: 'Delete', delete_q: 'Delete this record?', records: 'Records', by: 'By %{n}',
        vehicles: 'Vehicles',
        plate_lookup: 'Plate lookup', plate_ph: 'Plate number', lookup: 'Lookup',
        owner: 'Owner', model: 'Model', status: 'Status', reason: 'Reason',
        flag_vehicle: 'Flag a vehicle', flag_reason_ph: 'Reason for BOLO', flag: 'Flag', unflag: 'Unflag',
        unflag_q: 'Remove BOLO on %{p}?', active_bolos: 'Active BOLOs', no_bolos: 'No active BOLOs',
        not_flagged: 'Not flagged',
        no_units: 'No units on duty',
        confirm: 'Confirm', cancel: 'Cancel', close: 'Close', you: 'You', required: 'This field is required',
        new_call_toast: 'New call #%{id} · %{type}',
        load_fail: 'Could not load data', conn_fail: 'Connection failed',
        now: 'now', ago_m: '%{n}m ago', ago_h: '%{n}h ago', ago_d: '%{n}d ago',
        msg: {
            feature_disabled: 'This service is not available',
            no_player: 'Player not found', server_error: 'Something went wrong, try again',
            report_wait: 'Wait %{s}s before another report', report_open: 'You already have an open report', report_desc: 'Write the report details',
            report_sent: 'Report sent to police', report_sent_none: 'Report sent, no officers on duty right now',
            no_open_call: "You don't have an open report", call_cancelled: 'Report cancelled',
            not_leo: "You're not law enforcement", must_duty: 'You need to be on duty',
            call_missing: 'Call not found', already_responding: "You're already responding",
            call_accepted: 'Responding to call', call_closed: 'Call closed', call_not_yours: "You're not on this call",
            search_short: 'Type at least 2 characters', citizen_missing: 'Citizen not found',
            no_permission: "You don't have permission", record_empty: 'Write the record details', record_added: 'Record added',
            record_missing: 'Record not found', record_deleted: 'Record deleted',
            not_online: 'Citizen must be online', services_stopped: 'Citizen services suspended', services_activated: 'Citizen services activated',
            bad_plate: 'Invalid plate', bad_reason: 'Write a reason', not_owned: 'Plate is not registered',
            flagged: 'Plate %{plate} flagged', unflagged: 'BOLO removed from %{plate}', not_flagged: 'Plate is not flagged',
            plate_missing: 'No vehicle with plate %{plate}',
            cu_accepted: 'Officer %{name} accepted your report and is on the way', cu_closed: 'Your report was closed', cu_cancelled: 'Your report was cancelled',
            cu_closed_staff: 'Police closed your report', cu_expired: 'Your report has expired', cu_left: 'The caller left', done_demo: 'Done',
        },
    },
};

const APP = {
    prefix: 'police',
    staffPages: ['mdt'],
    events: ['refreshMDT', 'newCall', 'callUpdate'],
    state: { mdt: null, myRecords: null, mdtTab: 'calls', reportType: null, anonymous: false, cooldownUntil: 0, results: null, query: '', plateResult: null },
    pages: {},
};

function typeObj(list, id) {
    return (list || []).find(x => x.id === id);
}

function reportLabel(id) {
    const o = typeObj(state.data.config.reportTypes, id);
    return o ? label(o.label) : id;
}

function reportIcon(id) {
    const o = typeObj(state.data.config.reportTypes, id);
    return o ? o.icon : 'fa-shield-halved';
}

function recordObj(id) {
    return typeObj(state.data.config.recordTypes, id) || { icon: 'fa-note-sticky', label: id };
}

function jobLabel(name) {
    const j = state.data.config.jobs[name];
    return j ? label(j.label) : name;
}

function vehState(v) {
    const s = Number(v.state);
    if (s === 0) return ['st_out', 'blue'];
    if (s === 1) return ['st_garage', 'green'];
    if (s === 2) return ['st_impound', 'amber'];
    return ['st_unknown', ''];
}

function cooldownLeft() {
    return Math.max(0, Math.ceil((state.cooldownUntil - Date.now()) / 1000));
}

APP.afterData = res => {
    if (res.cooldownLeft) state.cooldownUntil = Date.now() + res.cooldownLeft * 1000;
};

APP.onGo = page => {
    if (page === 'mdt') loadMDT();
    if (page === 'me' && feat('MyRecords')) loadMyRecords();
};

APP.onRefresh = silent => {
    if (state.page === 'mdt') loadMDT();
    if (state.page === 'me' && !silent && feat('MyRecords')) loadMyRecords();
};

async function loadMDT() {
    const res = await nui('getStaff');
    if (res && res.ok) {
        state.mdt = res;
        if (state.page === 'mdt') render();
    }
}

async function loadMyRecords() {
    const res = await nui('getMyRecords');
    state.myRecords = (res && res.records) || [];
    if (state.page === 'me') render();
}

function licenseChips(list) {
    return state.data.config.licenses.map(l => {
        const has = (list || []).find(x => x.key === l.key)?.has;
        return `<span class="chip ${has ? 'green' : ''}"><i class="fa-solid ${has ? 'fa-check' : 'fa-xmark'}"></i> ${esc(label(l.label))}</span>`;
    }).join('');
}

function vehicleRows(list) {
    return list.map(v => {
        const [st, cls] = vehState(v);
        return `
        <div class="staff-row">
            <div class="plate">${esc(v.plate)}</div>
            <div style="flex:1;min-width:0">
                <div style="font-weight:700;font-size:0.86rem;text-transform:capitalize">${esc(v.vehicle || '-')}</div>
                ${v.isflagged ? `<div class="small" style="color:var(--danger)"><i class="fa-solid fa-triangle-exclamation"></i> ${esc(v.reason || '')}</div>` : ''}
            </div>
            ${v.isflagged ? `<span class="chip red">${t('flagged')}</span>` : ''}
            <span class="chip ${cls}">${t(st)}</span>
        </div>`;
    }).join('');
}

function recordRows(list, canDelete) {
    return `<div class="timeline">${list.map(r => {
        const o = recordObj(r.type);
        const cls = { warning: 'ic-amber', fine: 'ic-amber', arrest: 'ic-red', wanted: 'ic-red' }[r.type] || 'ic-blue';
        return `
        <div class="tl-item">
            <div class="tl-icon ${cls}"><i class="fa-solid ${esc(o.icon)}"></i></div>
            <div class="tl-body">
                <div class="tl-top"><span class="tl-title">${esc(label(o.label))}</span><span class="tl-date">${fdate(r.created_at)}</span></div>
                <div class="tl-details">${esc(r.details)}</div>
                <div class="tl-details"><i class="fa-solid fa-user-shield"></i> ${t('by', { n: esc(r.officer_name || '-') })}
                ${canDelete ? ` · <button class="link-btn" data-delrec="${r.id}">${t('delete')}</button>` : ''}</div>
            </div>
        </div>`;
    }).join('')}</div>`;
}

function myCallCard(compact) {
    const call = state.data.myCall;
    if (!call) return '';
    const accepted = call.status === 'accepted';
    return `
    <div class="card call-status ${accepted ? 'accepted' : ''}">
        <div class="status-line">
            <div class="status-icon ${accepted ? 'go' : 'wait'}"><i class="fa-solid ${accepted ? 'fa-car-on' : 'fa-hourglass-half'}"></i></div>
            <div style="flex:1">
                <div style="font-weight:800">${accepted ? t('call_on_way') : t('call_pending')}</div>
                <div class="small muted">${accepted ? t('officer', { name: esc(call.responder) }) : t('call_no', { id: call.id }) + ' · ' + esc(reportLabel(call.type)) + ' · ' + ago(call.created)}</div>
            </div>
        </div>
        <div class="track ${accepted ? '' : 'wait'}"><span></span></div>
        ${compact ? '' : `<div class="btn-row" style="margin-top:0.8rem">
            <button class="btn btn-soft btn-sm" data-act="callPolice"><i class="fa-solid fa-phone"></i> ${t('call')}</button>
            <button class="btn btn-outline btn-sm" data-act="cancelReport"><i class="fa-solid fa-xmark"></i> ${t('cancel_report')}</button>
        </div>`}
    </div>`;
}

APP.pages.home = () => {
    const d = state.data;
    const p = d.profile || {};
    const licCount = (p.licenses || []).filter(l => l.has).length;
    const flaggedCount = (d.vehicles || []).filter(v => v.isflagged).length;
    const greet = new Date().getHours() < 12 ? t('morning') : t('evening');
    return { html: `
    <div class="card hero">
        <div class="hero-row">
            <div>
                <div class="hello">${greet}</div>
                <div class="name">${esc(d.player.name)}</div>
            </div>
            <div class="hero-badge"><img src="logo.png" alt=""></div>
        </div>
        <div class="hero-meta">
            <span class="chip"><i class="fa-solid fa-id-card"></i> ${esc(d.player.citizenid)}</span>
            ${d.isStaff ? `<span class="chip"><i class="fa-solid fa-shield-halved"></i> ${esc(d.job.label)}</span>` : ''}
        </div>
    </div>

    ${myCallCard(true)}

    ${d.myCall || !feat('Report911') ? '' : `
    <button class="sos-big" data-go="report">
        <div class="sos-dot"><span>911</span></div>
        <div>
            <div class="t1">${t('report_911')}</div>
            <div class="t2">${d.leoCount > 0 ? t('officers_online', { n: d.leoCount }) : t('no_officers')}</div>
        </div>
        <i class="fa-solid fa-chevron-left arrow flip"></i>
    </button>`}

    ${flaggedCount && feat('Vehicles') ? `<div class="alert-bar"><i class="fa-solid fa-triangle-exclamation"></i> ${t('flagged_warn', { n: flaggedCount })}</div>` : ''}

    <div class="stats">
        ${feat('Services') ? `<button class="stat" data-go="me">
            <div class="stat-icon ${p.servicesStopped ? 'ic-red' : 'ic-green'}"><i class="fa-solid fa-building-columns"></i></div>
            <div class="stat-label">${t('services')}</div>
            <div class="stat-value">${p.servicesStopped ? t('services_stopped') : t('services_ok')}</div>
        </button>` : ''}
        ${feat('CriminalRecord') ? `<button class="stat" data-go="me">
            <div class="stat-icon ${p.hasRecord ? 'ic-amber' : 'ic-green'}"><i class="fa-solid fa-folder-open"></i></div>
            <div class="stat-label">${t('record')}</div>
            <div class="stat-value">${p.hasRecord ? t('has_record') : t('clean')}</div>
        </button>` : ''}
        ${feat('Jail') ? `<button class="stat" data-go="me">
            <div class="stat-icon ${p.jail > 0 ? 'ic-red' : 'ic-blue'}"><i class="fa-solid fa-dungeon"></i></div>
            <div class="stat-label">${t('jail')}</div>
            <div class="stat-value">${p.jail > 0 ? t('jail_months', { n: p.jail }) : t('not_jailed')}</div>
        </button>` : ''}
        ${feat('Licenses') ? `<button class="stat" data-go="me">
            <div class="stat-icon ic-blue"><i class="fa-solid fa-id-badge"></i></div>
            <div class="stat-label">${t('licenses')}</div>
            <div class="stat-value">${t('licenses_count', { a: licCount, b: d.config.licenses.length })}</div>
        </button>` : ''}
    </div>

    ${feat('Stations') ? `<div class="section-title">${t('stations')}</div>
    <div class="card">
        ${d.config.stations.map(s => `
        <div class="staff-row">
            <div class="status-icon ic-blue sm"><i class="fa-solid ${esc(s.icon)}"></i></div>
            <div style="flex:1;font-weight:700;font-size:0.86rem">${esc(label(s.label))}</div>
            <button class="btn btn-dark btn-sm" data-gps-x="${s.coords.x}" data-gps-y="${s.coords.y}"><i class="fa-solid fa-location-arrow"></i> GPS</button>
        </div>`).join('')}
    </div>` : ''}
    <div class="card">${row(t('your_location'), `<span class="small">${esc(d.street || '-')}</span>`, 'fa-location-dot')}</div>` };
};

APP.pages.report = () => {
    const d = state.data;
    if (d.myCall) {
        return { html: `${myCallCard(false)}
        <div class="card">
            ${row(t('case_type'), esc(reportLabel(d.myCall.type)))}
            ${row(t('description'), `<span class="small">${esc(d.myCall.message)}</span>`)}
            ${row(t('location'), `<span class="small">${esc(d.myCall.street)}</span>`)}
        </div>
        <div class="note">${t('stay_safe')}</div>` };
    }
    const cd = cooldownLeft();
    return { html: `
    <div class="card big-status" style="padding-bottom:1rem">
        <div class="ring-icon ic-red pulse"><i class="fa-solid fa-tower-broadcast"></i></div>
        <div class="bs-title">${t('whats_happening')}</div>
        <div class="bs-sub">${d.leoCount > 0 ? t('report_online', { n: d.leoCount }) : t('report_offline')}</div>
    </div>
    <div class="types">${d.config.reportTypes.map(x => `
        <button class="type ${state.reportType === x.id ? 'active' : ''}" data-type="${esc(x.id)}">
            <i class="fa-solid ${esc(x.icon)}"></i><span>${esc(label(x.label))}</span>
        </button>`).join('')}</div>
    <div class="field">
        <label>${t('report_desc')}</label>
        <textarea class="input" id="repMsg" maxlength="${d.config.maxMessage}" placeholder="${esc(t('report_ph'))}"></textarea>
        <div class="counter"><span id="repCount">0</span>/${d.config.maxMessage}</div>
    </div>
    ${d.config.allowAnonymous ? `
    <div class="card toggle-card">
        <div style="flex:1">
            <div style="font-weight:800;font-size:0.9rem"><i class="fa-solid fa-user-secret"></i> ${t('anonymous')}</div>
            <div class="small muted">${t('anonymous_sub')}</div>
        </div>
        <button class="switch ${state.anonymous ? 'on' : ''}" id="anonSwitch" aria-label="anonymous"></button>
    </div>` : ''}
    <button class="btn btn-danger" id="sendReport" ${cd > 0 ? 'disabled' : ''}>
        <i class="fa-solid fa-paper-plane"></i> ${cd > 0 ? t('wait_s', { n: cd }) : t('send_report')}
    </button>
    <div style="height:0.6rem"></div>
    <button class="btn btn-soft" data-act="callPolice"><i class="fa-solid fa-phone"></i> ${t('call_direct')}</button>
    <div class="note"><i class="fa-solid fa-location-crosshairs"></i> ${t('share_note')}</div>` };
};

APP.pages.me = () => {
    const d = state.data;
    const p = d.profile || {};
    return { html: `
    <div class="card">
        <div class="status-line" style="margin-bottom:0.6rem">
            <div class="avatar lg">${initials(d.player.name)}</div>
            <div>
                <div style="font-weight:800;font-size:1.05rem">${esc(d.player.name)}</div>
                <div class="small muted">${esc(d.player.citizenid)}</div>
            </div>
        </div>
        ${row(t('birthdate'), esc(p.birthdate || '-'), 'fa-cake-candles')}
        ${row(t('phone'), esc(d.player.phone || '-'), 'fa-phone')}
        ${p.bloodtype ? row(t('blood'), esc(p.bloodtype), 'fa-droplet') : ''}
    </div>
    <div class="stats">
        ${feat('Services') ? `<div class="stat">
            <div class="stat-icon ${p.servicesStopped ? 'ic-red' : 'ic-green'}"><i class="fa-solid fa-building-columns"></i></div>
            <div class="stat-label">${t('services')}</div>
            <div class="stat-value">${p.servicesStopped ? t('services_stopped') : t('services_ok')}</div>
        </div>` : ''}
        ${feat('CriminalRecord') ? `<div class="stat">
            <div class="stat-icon ${p.hasRecord ? 'ic-amber' : 'ic-green'}"><i class="fa-solid fa-folder-open"></i></div>
            <div class="stat-label">${t('record')}</div>
            <div class="stat-value">${p.hasRecord ? t('has_record') : t('clean')}</div>
            ${p.hasRecord && p.recordDate ? `<div class="small muted">${t('record_since', { d: fdate(p.recordDate, false) })}</div>` : ''}
        </div>` : ''}
    </div>
    ${feat('Jail') && p.jail > 0 ? `<div class="alert-bar"><i class="fa-solid fa-dungeon"></i> ${t('jail')}: ${t('jail_months', { n: p.jail })}</div>` : ''}
    ${feat('Licenses') ? `<div class="section-title">${t('licenses')}</div>
    <div class="card"><div class="injury-list" style="margin-top:0">${licenseChips(p.licenses)}</div></div>` : ''}
    ${feat('Vehicles') ? `<div class="section-title">${t('my_vehicles')}</div>
    <div class="card">${(d.vehicles || []).length ? vehicleRows(d.vehicles) : emptyBox('fa-car', t('no_vehicles'))}</div>` : ''}
    ${feat('MyRecords') ? `<div class="section-title">${t('my_records')}</div>
    <div class="card">${state.myRecords === null ? skeleton(1) : (state.myRecords.length ? recordRows(state.myRecords, false) : emptyBox('fa-shield-heart', t('no_records')))}</div>` : ''}` };
};

APP.pages.mdt = () => {
    const m = state.mdt;
    if (!m) return { html: skeleton(3) };
    const pending = m.calls.filter(c => c.status === 'pending').length;
    const tabs = ['calls', 'lookup', 'bolo', 'units'].filter(x => feat({ calls: 'StaffCalls', lookup: 'Lookup', bolo: 'Bolo', units: 'Units' }[x]));
    if (!tabs.includes(state.mdtTab)) state.mdtTab = tabs[0] || 'calls';
    let body = '';
    if (!tabs.length) body = '';
    else if (state.mdtTab === 'calls') body = mdtCalls(m);
    else if (state.mdtTab === 'lookup') body = mdtLookup();
    else if (state.mdtTab === 'bolo') body = mdtBolo(m);
    else body = m.staff.length ? `<div class="card">${staffRows(m.staff.map(s => Object.assign({}, s, { jobLabel: jobLabel(s.job) })), true)}</div>` : emptyBox('fa-users', t('no_units'));

    return { html: `
    <div class="card">
        <div class="duty-card">
            <div class="status-icon ${m.onDuty ? 'ic-green' : 'ic-red'}"><i class="fa-solid fa-user-shield"></i></div>
            <div style="flex:1">
                <div style="font-weight:800">${m.onDuty ? t('on_duty') : t('off_duty')}</div>
                <div class="small muted">${[esc(m.grade), m.points !== undefined && m.points !== null ? t('points', { n: m.points }) : '', m.callsign ? t('callsign', { c: esc(m.callsign) }) : ''].filter(Boolean).join(' · ')}</div>
            </div>
            <button class="switch ${m.onDuty ? 'on' : ''}" id="dutySwitch" aria-label="duty"></button>
        </div>
    </div>
    ${tabs.length > 1 ? `<div class="segmented ${tabs.length > 3 ? 'four' : ''}">
        ${tabs.includes('calls') ? `<button class="${state.mdtTab === 'calls' ? 'active' : ''}" data-mdttab="calls">${t('tab_calls')} ${pending ? `<span class="badge">${pending}</span>` : ''}</button>` : ''}
        ${tabs.includes('lookup') ? `<button class="${state.mdtTab === 'lookup' ? 'active' : ''}" data-mdttab="lookup">${t('tab_lookup')}</button>` : ''}
        ${tabs.includes('bolo') ? `<button class="${state.mdtTab === 'bolo' ? 'active' : ''}" data-mdttab="bolo">${t('tab_bolo')} ${m.bolos.length ? `<span class="chip mini-chip">${m.bolos.length}</span>` : ''}</button>` : ''}
        ${tabs.includes('units') ? `<button class="${state.mdtTab === 'units' ? 'active' : ''}" data-mdttab="units">${t('tab_units')}</button>` : ''}
    </div>` : ''}
    ${body}` };
};

function mdtCalls(m) {
    if (!m.calls.length) return emptyBox('fa-bell-slash', t('no_calls'));
    return m.calls.map(c => {
        const mine = (c.unitList || []).includes(m.mySrc);
        return `
        <div class="card call-card ${mine ? 'mine' : ''} ${c.status === 'pending' ? 'fresh' : ''}">
            <div class="cc-top">
                <div class="status-icon ${c.status === 'pending' ? 'ic-red' : 'ic-green'}"><i class="fa-solid ${esc(reportIcon(c.type))}"></i></div>
                <div class="cc-main">
                    <div class="cc-title">#${c.id} · ${esc(reportLabel(c.type))}
                        ${c.status === 'pending' ? `<span class="chip red">${t('new')}</span>` : `<span class="chip ${mine ? 'green' : 'blue'}">${mine ? t('responding') : t('units', { n: c.units })}</span>`}
                    </div>
                    <div class="cc-msg">${esc(c.message)}</div>
                    <div class="cc-meta">
                        <span><i class="fa-solid ${c.anonymous ? 'fa-user-secret' : 'fa-user'}"></i> ${c.anonymous ? t('anon') : esc(c.name)}</span>
                        <span><i class="fa-solid fa-location-dot"></i> ${esc(c.street)}</span>
                        <span><i class="fa-regular fa-clock"></i> ${ago(c.created)}</span>
                    </div>
                </div>
            </div>
            <div class="cc-actions">
                ${!mine ? `<button class="btn btn-green btn-sm" data-respond="${c.id}"><i class="fa-solid fa-car-on"></i> ${t('respond')}</button>` : ''}
                <button class="btn btn-soft btn-sm" data-gps-x="${c.coords.x}" data-gps-y="${c.coords.y}"><i class="fa-solid fa-location-arrow"></i> ${t('location')}</button>
                ${c.citizenid && feat('Lookup') ? `<button class="btn btn-soft btn-sm" data-citizen="${esc(c.citizenid)}"><i class="fa-solid fa-folder-open"></i> ${t('file')}</button>` : ''}
                ${c.phone ? `<button class="btn btn-soft btn-sm" data-dial="${esc(c.phone)}"><i class="fa-solid fa-phone"></i></button>` : ''}
                ${mine || c.status === 'pending' ? `<button class="btn btn-outline btn-sm" data-closecall="${c.id}"><i class="fa-solid fa-flag-checkered"></i> ${t('finish')}</button>` : ''}
            </div>
        </div>`;
    }).join('');
}

function mdtLookup() {
    const results = state.results;
    let list = `<div class="note" style="margin-top:0.2rem">${t('search_hint')}</div>`;
    if (results) {
        list = results.length ? `<div class="card">${results.map(r => `
            <button class="staff-row as-btn" data-citizen="${esc(r.citizenid)}">
                <div class="avatar">${initials(r.name)}</div>
                <div style="flex:1;min-width:0;text-align:start">
                    <div style="font-weight:700;font-size:0.88rem">${esc(r.name)}</div>
                    <div class="small muted">${esc(r.citizenid)} · ${esc(r.birthdate || '-')}</div>
                </div>
                <span class="chip ${r.online ? 'green' : ''}">${r.online ? t('online') : t('offline')}</span>
            </button>`).join('')}</div>` : emptyBox('fa-user-slash', t('no_results'));
    }
    return `
    <div class="search-bar">
        <input class="input" id="searchInput" maxlength="40" placeholder="${esc(t('search_ph'))}" value="${esc(state.query)}">
        <button class="btn btn-primary btn-sm" id="searchBtn"><i class="fa-solid fa-magnifying-glass"></i></button>
    </div>
    ${list}`;
}

function plateCard(v) {
    if (!v) return '';
    const [st, cls] = vehState(v);
    const flagged = Number(v.isflagged) === 1;
    return `
    <div class="card ${flagged ? 'danger-card' : ''}">
        <div class="status-line" style="margin-bottom:0.5rem">
            <div class="plate lg">${esc(v.plate)}</div>
            <div style="flex:1"></div>
            ${flagged ? `<span class="chip red"><i class="fa-solid fa-triangle-exclamation"></i> ${t('flagged')}</span>` : `<span class="chip green">${t('not_flagged')}</span>`}
        </div>
        ${row(t('model'), `<span style="text-transform:capitalize">${esc(v.vehicle || '-')}</span>`)}
        ${row(t('owner'), v.owner_cid ? `<button class="link-btn" data-citizen="${esc(v.owner_cid)}">${esc(v.owner_name || v.owner_cid)}</button>` : '-')}
        ${row(t('status'), `<span class="chip ${cls}">${t(st)}</span>`)}
        ${flagged ? row(t('reason'), `<span class="small">${esc(v.reason || '-')}</span>`) : ''}
        <div style="margin-top:0.7rem">
            ${flagged ? `<button class="btn btn-soft" data-unflag="${esc(v.plate)}"><i class="fa-solid fa-flag"></i> ${t('unflag')}</button>`
                      : `<button class="btn btn-danger" data-flagplate="${esc(v.plate)}"><i class="fa-solid fa-flag"></i> ${t('flag')}</button>`}
        </div>
    </div>`;
}

function mdtBolo(m) {
    return `
    <div class="search-bar">
        <input class="input plate-input" id="plateInput" maxlength="12" placeholder="${esc(t('plate_ph'))}">
        <button class="btn btn-primary btn-sm" id="plateBtn"><i class="fa-solid fa-magnifying-glass"></i></button>
    </div>
    ${plateCard(state.plateResult)}
    <div class="section-title">${t('active_bolos')}</div>
    ${m.bolos.length ? `<div class="card">${m.bolos.map(b => `
        <div class="staff-row">
            <div class="plate">${esc(b.plate)}</div>
            <div style="flex:1;min-width:0">
                <div style="font-weight:700;font-size:0.84rem">${esc(b.reason || '-')}</div>
                <div class="small muted" style="text-transform:capitalize">${esc(b.vehicle || '-')}${b.owner_name ? ' · ' + esc(b.owner_name) : ''}${b.flagged_at ? ' · ' + ago(b.flagged_at) : ''}</div>
            </div>
            <button class="icon-btn sm" data-unflag="${esc(b.plate)}" aria-label="unflag"><i class="fa-solid fa-xmark"></i></button>
        </div>`).join('')}</div>` : emptyBox('fa-car-side', t('no_bolos'))}`;
}

async function openCitizen(citizenid) {
    openModal(`<div class="loading" style="height:10rem"><span>${t('loading')}</span></div>`);
    const res = await nui('getCitizen', { citizenid });
    if (!res || !res.ok) { closeModal(); resToast(res); return; }
    renderCitizen(res);
}

function renderCitizen(res) {
    const p = res.profile;
    const canServices = state.mdt && state.mdt.canServices;
    const types = state.data.config.recordTypes;
    openModal(`
        <div class="status-line" style="margin-bottom:0.8rem">
            <div class="avatar lg">${initials(p.name)}</div>
            <div style="flex:1;min-width:0">
                <div class="modal-title" style="margin:0">${esc(p.name)}</div>
                <div class="small muted">${esc(p.citizenid)}</div>
            </div>
            <span class="chip ${p.online ? 'green' : ''}">${p.online ? t('online') : t('offline')}</span>
        </div>
        <div class="card">
            ${row(t('birthdate'), esc(p.birthdate || '-'))}
            ${row(t('gender'), Number(p.gender) === 1 ? t('female') : t('male'))}
            ${p.nationality ? row(t('nationality'), esc(p.nationality)) : ''}
            ${row(t('phone'), p.phone ? `<button class="link-btn" data-dial="${esc(p.phone)}">${esc(p.phone)}</button>` : '-')}
            ${row(t('job'), esc(p.job || '-'))}
            ${p.bloodtype ? row(t('blood'), esc(p.bloodtype)) : ''}
        </div>
        <div class="stats">
            <div class="stat">
                <div class="stat-icon ${p.servicesStopped ? 'ic-red' : 'ic-green'}"><i class="fa-solid fa-building-columns"></i></div>
                <div class="stat-label">${t('services')}</div>
                <div class="stat-value">${p.servicesStopped ? t('services_stopped') : t('services_ok')}</div>
            </div>
            <div class="stat">
                <div class="stat-icon ${p.hasRecord ? 'ic-amber' : 'ic-green'}"><i class="fa-solid fa-folder-open"></i></div>
                <div class="stat-label">${t('record')}</div>
                <div class="stat-value">${p.hasRecord ? t('has_record') : t('clean')}</div>
            </div>
        </div>
        ${p.jail > 0 ? `<div class="alert-bar"><i class="fa-solid fa-dungeon"></i> ${t('jail')}: ${t('jail_months', { n: p.jail })}</div>` : ''}
        ${canServices ? `<button class="btn ${p.servicesStopped ? 'btn-green' : 'btn-danger'}" id="cServices" style="margin-bottom:0.85rem">
            <i class="fa-solid ${p.servicesStopped ? 'fa-circle-check' : 'fa-ban'}"></i> ${p.servicesStopped ? t('activate_services') : t('stop_services')}</button>` : ''}
        ${feat('Licenses') ? `<div class="section-title">${t('licenses')}</div>
        <div class="card"><div class="injury-list" style="margin-top:0">${licenseChips(p.licenses)}</div></div>` : ''}
        ${feat('Vehicles') ? `<div class="section-title">${t('vehicles')}</div>
        <div class="card">${res.vehicles.length ? vehicleRows(res.vehicles) : emptyBox('fa-car', t('no_vehicles'))}</div>` : ''}
        ${feat('Records') ? `<div class="section-title">${t('add_record')}</div>
        <div class="card">
            <div class="chip-select" id="recTypes">${types.map((x, i) => `<button class="chip ${i === 0 ? 'blue' : ''}" data-rtype="${esc(x.id)}"><i class="fa-solid ${esc(x.icon)}"></i> ${esc(label(x.label))}</button>`).join('')}</div>
            <textarea class="input" id="recText" maxlength="400" style="min-height:4rem;margin-top:0.6rem" placeholder="${esc(t('record_ph'))}"></textarea>
            <div style="height:0.6rem"></div>
            <button class="btn btn-dark" id="recSave"><i class="fa-solid fa-plus"></i> ${t('save')}</button>
        </div>
        <div class="section-title">${t('records')}</div>
        <div class="card" id="recList">${res.records.length ? recordRows(res.records, true) : emptyBox('fa-shield-heart', t('no_records'))}</div>` : ''}
        <button class="btn btn-soft" id="cClose">${t('close')}</button>`);

    let rtype = types[0] && types[0].id;
    $sheet.querySelectorAll('[data-rtype]').forEach(b => b.onclick = () => {
        rtype = b.dataset.rtype;
        $sheet.querySelectorAll('[data-rtype]').forEach(x => x.classList.toggle('blue', x === b));
    });
    $sheet.querySelectorAll('[data-dial]').forEach(b => b.onclick = () => nui('callNumber', { number: b.dataset.dial }));
    document.getElementById('cClose').onclick = closeModal;
    if (document.getElementById('recSave')) document.getElementById('recSave').onclick = async ev => {
        const details = document.getElementById('recText').value.trim();
        if (!details) return toast(tm('record_empty'), false);
        const r = await act(ev.currentTarget, 'addRecord', { citizenid: p.citizenid, type: rtype, details });
        if (r.ok) { res.records = r.records; renderCitizen(res); }
    };
    $sheet.querySelectorAll('[data-delrec]').forEach(b => b.onclick = async () => {
        const r = await act(b, 'deleteRecord', { id: Number(b.dataset.delrec) });
        if (r.ok) { res.records = r.records; renderCitizen(res); }
    });
    const sv = document.getElementById('cServices');
    if (sv) sv.onclick = async () => {
        const stop = !p.servicesStopped;
        const r = await act(sv, 'setServices', { citizenid: p.citizenid, stop });
        if (r.ok) { p.servicesStopped = stop; renderCitizen(res); }
    };
}

APP.bind = c => {
    const q = s => c.querySelectorAll(s);
    if (!feat('CallPolice')) q('[data-act="callPolice"]').forEach(b => b.remove());
    q('[data-act="callPolice"]').forEach(b => b.onclick = () => nui('callPolice'));
    q('[data-act="cancelReport"]').forEach(b => b.onclick = async () => {
        if (!await confirmBox({ title: t('cancel_report'), text: t('cancel_report_q'), ok: t('cancel_report'), danger: true })) return;
        act(null, 'cancelReport', {}, () => loadData(true));
    });
    q('[data-type]').forEach(b => b.onclick = () => {
        state.reportType = b.dataset.type;
        q('[data-type]').forEach(x => x.classList.toggle('active', x === b));
    });
    const msg = document.getElementById('repMsg');
    if (msg) msg.oninput = () => { document.getElementById('repCount').textContent = msg.value.length; };
    const anon = document.getElementById('anonSwitch');
    if (anon) anon.onclick = () => { state.anonymous = !state.anonymous; anon.classList.toggle('on', state.anonymous); };
    const send = document.getElementById('sendReport');
    if (send) send.onclick = async () => {
        if (!state.reportType) return toast(t('pick_type'), false);
        const message = msg.value.trim();
        if (!message) return toast(tm('report_desc'), false);
        const r = await act(send, 'sendReport', { type: state.reportType, message, anonymous: state.anonymous });
        if (r.ok) {
            state.reportType = null;
            state.anonymous = false;
            state.cooldownUntil = Date.now() + state.data.config.cooldown * 1000;
            loadData(true);
        }
    };

    const duty = document.getElementById('dutySwitch');
    if (duty) duty.onclick = async () => {
        duty.classList.toggle('on');
        await nui('toggleDuty');
        setTimeout(() => { loadMDT(); loadData(true); }, 900);
    };
    q('[data-mdttab]').forEach(b => b.onclick = () => { state.mdtTab = b.dataset.mdttab; render(); });
    q('[data-respond]').forEach(b => b.onclick = () => act(b, 'respondCall', { id: Number(b.dataset.respond) }, () => loadMDT()));
    q('[data-closecall]').forEach(b => b.onclick = async () => {
        if (!await confirmBox({ title: t('finish_call'), text: t('finish_call_q'), ok: t('finish') })) return;
        act(null, 'closeCall', { id: Number(b.dataset.closecall) }, () => loadMDT());
    });
    q('[data-citizen]').forEach(b => b.onclick = () => openCitizen(b.dataset.citizen));

    const sIn = document.getElementById('searchInput');
    const doSearch = async () => {
        state.query = sIn.value.trim();
        const r = await nui('search', { query: state.query });
        if (!r.ok) return resToast(r);
        state.results = r.results;
        render();
    };
    if (sIn) {
        document.getElementById('searchBtn').onclick = doSearch;
        sIn.onkeydown = e => { if (e.key === 'Enter') doSearch(); };
    }

    const pIn = document.getElementById('plateInput');
    const doPlate = async () => {
        const plate = pIn.value.trim();
        if (!plate) return;
        const r = await nui('lookupPlate', { plate });
        if (!r.ok) { state.plateResult = null; resToast(r); return render(); }
        state.plateResult = r.vehicle;
        render();
    };
    if (pIn) {
        document.getElementById('plateBtn').onclick = doPlate;
        pIn.onkeydown = e => { if (e.key === 'Enter') doPlate(); };
    }
    q('[data-flagplate]').forEach(b => b.onclick = async () => {
        const reason = await promptBox({ title: t('flag_vehicle') + ' · ' + b.dataset.flagplate, placeholder: t('flag_reason_ph'), ok: t('flag'), danger: true, max: 200, required: true });
        if (!reason) return;
        const r = await act(null, 'flagPlate', { plate: b.dataset.flagplate, reason });
        if (r.ok) {
            const lk = await nui('lookupPlate', { plate: b.dataset.flagplate });
            if (lk.ok) state.plateResult = lk.vehicle;
            loadMDT();
        }
    });
    q('[data-unflag]').forEach(b => b.onclick = async () => {
        if (!await confirmBox({ title: t('unflag'), text: t('unflag_q', { p: esc(b.dataset.unflag) }), ok: t('unflag') })) return;
        const r = await act(null, 'unflagPlate', { plate: b.dataset.unflag });
        if (r.ok) {
            if (state.plateResult && state.plateResult.plate === b.dataset.unflag) state.plateResult.isflagged = 0;
            loadMDT();
        }
    });
};

APP.onEvent = (action, data) => {
    if (action === 'refreshMDT' && state.data && state.data.isStaff) loadMDT();
    if (action === 'newCall') {
        if (state.page === 'mdt') { state.mdtTab = 'calls'; loadMDT(); }
        else toast(t('new_call_toast', { id: data.id, type: reportLabel(data.type) }), true);
    }
    if (action === 'callUpdate') {
        if (data && data.key) toast(tm(data.key, data.args), data.status !== 'closed');
        loadData(true);
    }
};

APP.onTick = () => {
    if (state.page !== 'report') return;
    const btn = document.getElementById('sendReport');
    if (!btn) return;
    const cd = cooldownLeft();
    btn.disabled = cd > 0;
    btn.innerHTML = `<i class="fa-solid fa-paper-plane"></i> ${cd > 0 ? t('wait_s', { n: cd }) : t('send_report')}`;
};

APP.mock = event => {
    const n = Math.floor(Date.now() / 1000);
    const L = (ar, en) => ({ ar, en });
    const lic = [{ key: 'driver', has: true }, { key: 'weapon', has: false }, { key: 'business', has: true }, { key: 'hunt', has: false }, { key: 'tmt', has: false }];
    if (event === 'getData') return {
        ok: true,
        player: { name: 'Tameem Mubarak', citizenid: 'PXL48213', phone: '5551234', birthdate: '2006-04-12' },
        profile: { citizenid: 'PXL48213', name: 'Tameem Mubarak', birthdate: '2006-04-12', servicesStopped: false, jail: 0, hasRecord: true, recordDate: n - 864000, licenses: lic, bloodtype: 'O+' },
        vehicles: [{ plate: 'PXL 001', vehicle: 'sultan', state: 1 }, { plate: 'TMT 777', vehicle: 'adder', state: 0, isflagged: 1, reason: 'Hit and run' }],
        leoCount: 4, myCall: null, isStaff: true, onDuty: true, job: { name: 'police', label: 'LSPD', grade: 'Sergeant' }, street: 'Vespucci Blvd - Little Seoul',
        config: {
            reportTypes: [
                { id: 'robbery', icon: 'fa-sack-dollar', label: L('سرقة', 'Robbery') }, { id: 'shooting', icon: 'fa-person-rifle', label: L('إطلاق نار', 'Shots fired') },
                { id: 'assault', icon: 'fa-hand-fist', label: L('اعتداء', 'Assault') }, { id: 'theft', icon: 'fa-car-tunnel', label: L('سرقة مركبة', 'Vehicle theft') },
                { id: 'suspicious', icon: 'fa-user-secret', label: L('اشتباه', 'Suspicious') }, { id: 'traffic', icon: 'fa-car-burst', label: L('مخالفة مرورية', 'Traffic') },
                { id: 'threat', icon: 'fa-triangle-exclamation', label: L('تهديد', 'Threat') }, { id: 'noise', icon: 'fa-volume-high', label: L('إزعاج', 'Disturbance') },
                { id: 'other', icon: 'fa-circle-question', label: L('أخرى', 'Other') },
            ],
            recordTypes: [{ id: 'note', icon: 'fa-note-sticky', label: L('ملاحظة', 'Note') }, { id: 'warning', icon: 'fa-triangle-exclamation', label: L('إنذار', 'Warning') }, { id: 'fine', icon: 'fa-receipt', label: L('مخالفة', 'Citation') }, { id: 'arrest', icon: 'fa-handcuffs', label: L('قبض', 'Arrest') }],
            licenses: [{ key: 'driver', label: L('رخصة قيادة', 'Driver license') }, { key: 'weapon', label: L('رخصة سلاح', 'Weapon license') }, { key: 'business', label: L('سجل تجاري', 'Business license') }, { key: 'hunt', label: L('رخصة صيد', 'Hunting license') }, { key: 'tmt', label: L('رخصة محاماة', 'Law license') }],
            stations: [{ label: L('مركز الشرطة', 'Police Station'), icon: 'fa-building-shield', coords: { x: 0, y: 0 } }, { label: L('مقر المباحث', 'FBI Office'), icon: 'fa-user-secret', coords: { x: 0, y: 0 } }],
            jobs: { police: { label: L('الشرطة', 'Police') }, sheriff: { label: L('الشريف', 'Sheriff') } },
            allowAnonymous: true, cooldown: 60, maxMessage: 250,
        },
    };
    if (event === 'getMyRecords') return { ok: true, records: [{ id: 1, type: 'fine', details: 'Speeding on Great Ocean Hwy', officer_name: 'Sgt. Fahad', created_at: n - 86400 }] };
    if (event === 'getStaff') return { ok: true, onDuty: true, points: 31, grade: 'Sergeant', callsign: '1-A-12', mySrc: 1, canServices: true,
        calls: [
            { id: 7, type: 'robbery', message: 'Two masked men robbing the store on Grove', street: 'Grove St - Davis', name: 'Khalid', phone: '5550001', citizenid: 'AB12', status: 'pending', units: 0, unitList: [], created: n - 90, coords: { x: 0, y: 0 } },
            { id: 6, type: 'suspicious', message: 'Someone watching houses for an hour', street: 'Mirror Park', anonymous: true, status: 'accepted', units: 2, unitList: [1, 4], created: n - 700, coords: { x: 0, y: 0 } },
        ],
        staff: [{ name: 'Tameem Mubarak', job: 'police', grade: 'Sergeant', callsign: '1-A-12', me: true }, { name: 'Fahad', job: 'sheriff', grade: 'Deputy', callsign: 'S-21' }],
        bolos: [{ plate: 'TMT777', reason: 'Hit and run', vehicle: 'adder', owner_name: 'Tameem Mubarak', flagged_at: n - 5400 }],
    };
    if (event === 'search') return { ok: true, results: [{ citizenid: 'AB12', name: 'Khalid Saleh', birthdate: '1999-02-01', online: true }] };
    if (event === 'getCitizen') return { ok: true, profile: { citizenid: 'AB12', name: 'Khalid Saleh', birthdate: '1999-02-01', gender: 0, phone: '5550001', job: 'Mechanic', online: true, servicesStopped: false, jail: 0, hasRecord: false, licenses: lic }, vehicles: [], records: [] };
    if (event === 'lookupPlate') return { ok: true, vehicle: { plate: 'TMT777', vehicle: 'adder', state: 0, owner_cid: 'PXL48213', owner_name: 'Tameem Mubarak', isflagged: 1, reason: 'Hit and run' } };
    return { ok: true, key: 'done_demo' };
};

const RES = (typeof resourceName !== 'undefined' && resourceName) || 'PixelGovApps';
const MOCK = location.protocol === 'file:' || location.search.includes('mock');
const QS = new URLSearchParams(location.search);

const state = Object.assign({
    data: null,
    page: 'home',
    sub: null,
    loading: false,
    lang: null,
    h12: false,
}, APP.state || {});

const $app = document.getElementById('app');
const $content = document.getElementById('content');
const $title = document.getElementById('pageTitle');
const $modal = document.getElementById('modal');
const $sheet = document.getElementById('modalSheet');

function phoneSettings() {
    return (typeof settings !== 'undefined' && settings) || {};
}

function detectLang(s) {
    const raw = String(QS.get('lang') || (s && s.locale) || navigator.language || 'en').toLowerCase();
    if (raw.startsWith('ar')) return 'ar';
    return 'en';
}

function dict() {
    return I18N[state.lang] || I18N.en;
}

function fill(str, args) {
    if (!args) return str;
    return String(str).replace(/%\{(\w+)\}/g, (_, k) => (args[k] !== undefined && args[k] !== null ? args[k] : ''));
}

function t(key, args) {
    const d = dict();
    const v = d[key] !== undefined ? d[key] : (I18N.en[key] !== undefined ? I18N.en[key] : key);
    return typeof v === 'string' ? fill(v, args) : v;
}

function tm(key, args) {
    if (!key) return '';
    const a = Object.assign({}, args || {});
    if (a.amount !== undefined) a.amount = money(a.amount);
    const m = (dict().msg || {})[key] || I18N.en.msg[key] || key;
    return fill(m, a);
}

function label(v) {
    if (v && typeof v === 'object') return v[state.lang] || v.en || v.ar || '';
    return v || '';
}

function esc(v) {
    return String(v ?? '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
}

function money(n) {
    return '$' + Number(n || 0).toLocaleString('en-US');
}

function ago(ts) {
    const diff = Math.max(0, Math.floor(Date.now() / 1000 - ts));
    if (diff < 60) return t('now');
    if (diff < 3600) return t('ago_m', { n: Math.floor(diff / 60) });
    if (diff < 86400) return t('ago_h', { n: Math.floor(diff / 3600) });
    return t('ago_d', { n: Math.floor(diff / 86400) });
}

function fdate(ts, withTime = true) {
    if (!ts) return '-';
    const d = new Date(ts * 1000);
    let h = d.getHours();
    let suffix = '';
    if (state.h12) {
        suffix = h >= 12 ? (state.lang === 'ar' ? ' م' : ' PM') : (state.lang === 'ar' ? ' ص' : ' AM');
        h = h % 12 || 12;
    }
    const date = d.getDate() + '/' + (d.getMonth() + 1) + '/' + d.getFullYear();
    return withTime ? date + ' ' + String(h).padStart(2, '0') + ':' + String(d.getMinutes()).padStart(2, '0') + suffix : date;
}

function initials(name) {
    return esc((name || '?').trim().charAt(0).toUpperCase());
}

function feat(k) {
    return !state.data || !state.data.features || state.data.features[k] !== false;
}

async function nui(event, payload = {}) {
    if (MOCK) return APP.mock(event, payload);
    event = APP.prefix + '_' + event;
    try {
        if (typeof fetchNui === 'function') {
            const r = await fetchNui(event, payload);
            return r ?? {};
        }
        const resp = await fetch(`https://${RES}/${event}`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json; charset=UTF-8' },
            body: JSON.stringify(payload),
        });
        return await resp.json();
    } catch (e) {
        return { ok: false, key: 'conn_fail' };
    }
}

function toast(msg, ok = true) {
    if (!msg) return;
    const wrap = document.getElementById('toasts');
    const el = document.createElement('div');
    el.className = 'toast ' + (ok ? 'ok' : 'err');
    el.innerHTML = `<i class="fa-solid ${ok ? 'fa-circle-check' : 'fa-circle-exclamation'}"></i><span>${esc(msg)}</span>`;
    wrap.appendChild(el);
    setTimeout(() => el.classList.add('out'), 2800);
    setTimeout(() => el.remove(), 3150);
}

function resToast(res) {
    if (!res) return;
    if (res.key === 'conn_fail') return toast(t('conn_fail'), false);
    if (res.key) toast(tm(res.key, res.args), !!res.ok);
}

function openModal(html) {
    $sheet.innerHTML = '<div class="grabber"></div>' + html;
    $modal.classList.remove('hidden');
}

function closeModal() {
    $modal.classList.add('hidden');
    $sheet.innerHTML = '';
}

$modal.addEventListener('click', e => {
    if (e.target === $modal) closeModal();
});

function confirmBox({ title, text, ok, danger = false }) {
    return new Promise(resolve => {
        openModal(`
            <div class="modal-title">${esc(title)}</div>
            <div class="modal-text">${text}</div>
            <div class="btn-row">
                <button class="btn ${danger ? 'btn-danger' : 'btn-dark'}" id="mOk">${esc(ok || t('confirm'))}</button>
                <button class="btn btn-soft" id="mNo">${t('cancel')}</button>
            </div>`);
        document.getElementById('mOk').onclick = () => { closeModal(); resolve(true); };
        document.getElementById('mNo').onclick = () => { closeModal(); resolve(false); };
    });
}

function promptBox({ title, placeholder, ok, danger = false, max = 300, required = false, value = '' }) {
    return new Promise(resolve => {
        openModal(`
            <div class="modal-title">${esc(title)}</div>
            <div class="field" style="margin-top:0.8rem"><textarea class="input" id="pbText" maxlength="${max}" style="min-height:4.5rem" placeholder="${esc(placeholder || '')}">${esc(value)}</textarea></div>
            <div class="btn-row">
                <button class="btn ${danger ? 'btn-danger' : 'btn-dark'}" id="pbOk">${esc(ok || t('confirm'))}</button>
                <button class="btn btn-soft" id="pbNo">${t('cancel')}</button>
            </div>`);
        document.getElementById('pbOk').onclick = () => {
            const v = document.getElementById('pbText').value.trim();
            if (required && !v) return toast(t('required'), false);
            closeModal();
            resolve(v);
        };
        document.getElementById('pbNo').onclick = () => { closeModal(); resolve(null); };
    });
}

async function act(btn, event, payload, after) {
    if (btn) btn.disabled = true;
    const res = await nui(event, payload);
    if (btn) btn.disabled = false;
    resToast(res);
    if (after) await after(res || {});
    return res || {};
}

function emptyBox(icon, text) {
    return `<div class="empty"><i class="fa-solid ${icon}"></i><div>${esc(text)}</div></div>`;
}

function skeleton(n = 3) {
    return Array.from({ length: n }, () => '<div class="card skel"><div class="sk a"></div><div class="sk b"></div><div class="sk c"></div></div>').join('');
}

function row(labelText, value, icon) {
    return `<div class="list-row"><span class="lr-label">${icon ? `<i class="fa-solid ${icon}"></i> ` : ''}${labelText}</span><span class="lr-value">${value}</span></div>`;
}

function staffRows(list, showMe) {
    return list.map(s => `
        <div class="staff-row">
            <div class="avatar">${initials(s.name)}</div>
            <div style="flex:1;min-width:0">
                <div style="font-weight:700;font-size:0.88rem">${esc(s.name)} ${showMe && s.me ? `<span class="chip blue">${t('you')}</span>` : ''}</div>
                <div class="small muted">${[s.jobLabel, s.grade, s.callsign].filter(Boolean).map(esc).join(' · ')}</div>
            </div>
            ${s.phone && !s.me ? `<button class="icon-btn sm" data-dial="${esc(s.phone)}" aria-label="call"><i class="fa-solid fa-phone"></i></button>` : ''}
            <span class="chip ${s.onduty === false ? '' : 'green'}">${s.onduty === false ? t('off_duty') : `<span class="live"></span>${t('online')}`}</span>
        </div>`).join('');
}

function applySettings(s) {
    s = s || phoneSettings();
    const lang = detectLang(s);
    const changed = lang !== state.lang;
    state.lang = lang;
    state.h12 = !!(s.time && s.time.twelveHourClock);

    const docTheme = document.documentElement.dataset.theme || document.body.dataset.theme;
    const theme = QS.get('dark') ? 'dark' : ((s.display && s.display.theme) || docTheme || 'light');
    $app.classList.toggle('dark', theme === 'dark');

    document.documentElement.lang = lang;
    document.documentElement.dir = lang === 'ar' ? 'rtl' : 'ltr';
    document.getElementById('brandSub').textContent = t('brand');
    document.querySelectorAll('[data-i18n]').forEach(el => { el.textContent = t(el.dataset.i18n); });

    if (changed) nui('setLocale', { locale: lang });
    return changed;
}

if (typeof onSettingsChange === 'function') {
    onSettingsChange(s => { applySettings(s); render(); });
}

async function loadData(silent) {
    if (state.loading) return;
    state.loading = true;
    const btn = document.getElementById('refreshBtn');
    if (!silent) btn.classList.add('spin');
    const res = await nui('getData');
    state.loading = false;
    btn.classList.remove('spin');
    if (!res || res.ok === false) {
        if (!state.data) $content.innerHTML = emptyBox('fa-wifi', res && res.key ? tm(res.key, res.args) : t('load_fail'));
        return;
    }
    state.data = res;
    if (APP.afterData) APP.afterData(res);
    document.querySelectorAll('.tab[data-staff]').forEach(x => x.classList.toggle('hidden', !res.isStaff));
    document.querySelectorAll('.tab[data-feature]').forEach(x => {
        if (!feat(x.dataset.feature)) x.classList.add('hidden');
    });
    const blocked = (!res.isStaff && APP.staffPages.includes(state.page)) ||
        document.querySelector(`.tab[data-page="${state.page}"]`)?.classList.contains('hidden');
    if (blocked) state.page = 'home';
    render();
}

function go(page, sub = null) {
    state.page = page;
    state.sub = sub;
    document.querySelectorAll('.tab').forEach(x => x.classList.toggle('active', x.dataset.page === page));
    if (APP.onGo) APP.onGo(page, sub);
    render();
    $content.scrollTop = 0;
}

document.querySelectorAll('.tab').forEach(x => x.addEventListener('click', () => go(x.dataset.page)));
document.getElementById('refreshBtn').addEventListener('click', () => {
    loadData();
    if (APP.onRefresh) APP.onRefresh();
});

function render() {
    if (!state.data) return;
    const page = APP.pages[state.page];
    if (!page) return;
    const out = page();
    $title.textContent = out.title || t('title_' + state.page);
    $content.innerHTML = `<div class="page">${out.html}</div>`;
    bindCommon();
    if (APP.bind) APP.bind($content);
}

function bindCommon() {
    const q = s => $content.querySelectorAll(s);
    q('[data-go]').forEach(b => b.onclick = () => go(b.dataset.go, b.dataset.sub || null));
    q('[data-dial]').forEach(b => b.onclick = () => nui('callNumber', { number: b.dataset.dial }));
    q('[data-gps-x]').forEach(b => b.onclick = () => nui('setWaypoint', { x: Number(b.dataset.gpsX), y: Number(b.dataset.gpsY) }));
}

let lastEvt = { k: '', t: 0 };

function onAppEvent(action, data) {
    const key = action + JSON.stringify(data || '');
    const now = Date.now();
    if (lastEvt.k === key && now - lastEvt.t < 150) return;
    lastEvt = { k: key, t: now };
    if (action === 'refresh') loadData(true);
    if (APP.onEvent) APP.onEvent(action, data);
}

const EVENTS = ['refresh'].concat(APP.events || []);

if (typeof onNuiEvent === 'function') {
    EVENTS.forEach(a => onNuiEvent(a, d => onAppEvent(a, d)));
}

window.addEventListener('message', e => {
    const m = e.data;
    if (m && typeof m === 'object' && m.action && EVENTS.includes(m.action)) onAppEvent(m.action, m.data);
});

setInterval(() => {
    if (document.hidden) return;
    if ($modal.classList.contains('hidden') && !document.activeElement?.matches('input, textarea, select')) {
        loadData(true);
        if (APP.onRefresh) APP.onRefresh(true);
    }
}, 15000);

setInterval(() => {
    if (document.hidden) return;
    if (APP.onTick) APP.onTick();
}, 1000);

function boot() {
    applySettings();
    loadData();
    if (MOCK && QS.get('page')) setTimeout(() => go(QS.get('page'), QS.get('sub')), 60);
}

boot();
