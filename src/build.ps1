$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
if (-not (Test-Path (Join-Path $root "src\prefix.html"))) {
  $root = "C:\Users\khass\Projects\Private Healthcare"
}
$prefix = [System.IO.File]::ReadAllText((Join-Path $root "src\prefix.html"))
$suffix = [System.IO.File]::ReadAllText((Join-Path $root "src\suffix.html"))
$pages = @(
  @{ file = "index.html"; page = "home"; title = "Private healthcare at Elangani | Elangani Mental Health Trust"; desc = "Private mental healthcare from Elangani Mental Health Trust. Consultant-led care for mood, memory, therapy and neuromodulation."; body = "home.html" },
  @{ file = "about.html"; page = "about"; title = "About | Elangani Private Healthcare"; desc = "Elangani Mental Health Trust is a high-performing NHS trust. Surplus from private care is reinvested in NHS services."; body = "about.html" },
  @{ file = "patients.html"; page = "patients"; title = "Patients | Elangani Private Healthcare"; desc = "Paying for treatment, terms and conditions, and complaints and feedback for private patients."; body = "patients.html" },
  @{ file = "paying.html"; page = "patients"; title = "Paying for treatment | Elangani Private Healthcare"; desc = "Self-pay and insured private mental health care, guide fees, estimates and how to pay an invoice."; body = "paying.html" },
  @{ file = "terms.html"; page = "patients"; title = "Terms and conditions | Elangani Private Healthcare"; desc = "Sample terms for private healthcare at Elangani Mental Health Trust."; body = "terms.html" },
  @{ file = "feedback.html"; page = "patients"; title = "Complaints and feedback | Elangani Private Healthcare"; desc = "How to give a compliment, raise a concern or make a formal complaint."; body = "feedback.html" },
  @{ file = "treatments.html"; page = "treatments"; title = "Treatments | Elangani Private Healthcare"; desc = "Mood disorders, memory assessments, psychological therapies, interventional psychiatry and medicolegal services."; body = "treatments.html" },
  @{ file = "mood.html"; page = "treatments"; title = "Mood disorders | Elangani Private Healthcare"; desc = "Consultant assessment and treatment for depression, anxiety and related mood conditions."; body = "mood.html" },
  @{ file = "memory.html"; page = "treatments"; title = "Memory assessments | Elangani Private Healthcare"; desc = "Private memory assessment with an old age psychiatrist and a psychologist."; body = "memory.html" },
  @{ file = "psychological.html"; page = "treatments"; title = "Psychological therapies | Elangani Private Healthcare"; desc = "Psychological therapy with consultant clinical psychologists."; body = "psychological.html" },
  @{ file = "interventional.html"; page = "treatments"; title = "Interventional psychiatry | Elangani Private Healthcare"; desc = "Consultant-led rTMS and tDCS for suitable adults with depression."; body = "interventional.html" },
  @{ file = "medicolegal.html"; page = "treatments"; title = "Medicolegal services | Elangani Private Healthcare"; desc = "Expert psychiatric and psychological reports for solicitors, insurers and the court."; body = "medicolegal.html" },
  @{ file = "learning.html"; page = "learning"; title = "Learning | Elangani Private Healthcare"; desc = "Courses in trauma informed care and the teaching of rTMS, plus seminars for clinicians."; body = "learning.html" },
  @{ file = "course-trauma.html"; page = "learning"; title = "Trauma informed care | Elangani Private Healthcare"; desc = "A two-day introduction to trauma-informed approaches, team formulation and stabilisation skills."; body = "course-trauma.html" },
  @{ file = "course-rtms.html"; page = "learning"; title = "Teaching of rTMS | Elangani Private Healthcare"; desc = "A three-day course introducing the clinical teaching of repetitive transcranial magnetic stimulation."; body = "course-rtms.html" },
  @{ file = "consultants.html"; page = "consultants"; title = "Our consultants | Elangani Private Healthcare"; desc = "Consultant psychiatrists, a neuromodulation nurse consultant and consultant clinical psychologists."; body = "consultants.html" },
  @{ file = "consultant-leila-rahman.html"; page = "consultants"; title = "Dr Leila Rahman | Elangani Private Healthcare"; desc = "Profile of Dr Leila Rahman, consultant psychiatrist for mood disorders."; body = "consultant-leila-rahman.html" },
  @{ file = "consultant-marcus-ellison.html"; page = "consultants"; title = "Dr Marcus Ellison | Elangani Private Healthcare"; desc = "Profile of Dr Marcus Ellison, consultant psychiatrist for interventional psychiatry."; body = "consultant-marcus-ellison.html" },
  @{ file = "consultant-catherine-adeyemi.html"; page = "consultants"; title = "Dr Catherine Adeyemi | Elangani Private Healthcare"; desc = "Profile of Dr Catherine Adeyemi, consultant old age psychiatrist."; body = "consultant-catherine-adeyemi.html" },
  @{ file = "consultant-nuala-byrne.html"; page = "consultants"; title = "Nuala Byrne | Elangani Private Healthcare"; desc = "Profile of Nuala Byrne, nurse consultant in neuromodulation."; body = "consultant-nuala-byrne.html" },
  @{ file = "consultant-hannah-okoye.html"; page = "consultants"; title = "Dr Hannah Okoye | Elangani Private Healthcare"; desc = "Profile of Dr Hannah Okoye, consultant clinical psychologist."; body = "consultant-hannah-okoye.html" },
  @{ file = "consultant-tomasz-zielinski.html"; page = "consultants"; title = "Dr Tomasz Zielinski | Elangani Private Healthcare"; desc = "Profile of Dr Tomasz Zielinski, consultant clinical psychologist for older adults."; body = "consultant-tomasz-zielinski.html" },
  @{ file = "consultant-amina-hassan.html"; page = "consultants"; title = "Dr Amina Hassan | Elangani Private Healthcare"; desc = "Profile of Dr Amina Hassan, consultant psychiatrist for anxiety and mood disorders."; body = "consultant-amina-hassan.html" },
  @{ file = "consultant-maryam-siddiqi.html"; page = "consultants"; title = "Dr Maryam Siddiqi | Elangani Private Healthcare"; desc = "Profile of Dr Maryam Siddiqi, consultant old age psychiatrist."; body = "consultant-maryam-siddiqi.html" },
  @{ file = "consultant-daniel-okonkwo.html"; page = "consultants"; title = "Dr Daniel Okonkwo | Elangani Private Healthcare"; desc = "Profile of Dr Daniel Okonkwo, consultant psychiatrist for mood disorders."; body = "consultant-daniel-okonkwo.html" },
  @{ file = "consultant-geoffrey-hale.html"; page = "consultants"; title = "Dr Geoffrey Hale | Elangani Private Healthcare"; desc = "Profile of Dr Geoffrey Hale, consultant psychiatrist for depression that has not responded to earlier treatment."; body = "consultant-geoffrey-hale.html" },
  @{ file = "consultant-imogen-shaw.html"; page = "consultants"; title = "Dr Imogen Shaw | Elangani Private Healthcare"; desc = "Profile of Dr Imogen Shaw, consultant psychiatrist for anxiety disorders."; body = "consultant-imogen-shaw.html" },
  @{ file = "consultant-helen-cho.html"; page = "consultants"; title = "Dr Helen Cho | Elangani Private Healthcare"; desc = "Profile of Dr Helen Cho, consultant psychiatrist in interventional psychiatry."; body = "consultant-helen-cho.html" },
  @{ file = "consultant-sophie-laurent.html"; page = "consultants"; title = "Dr Sophie Laurent | Elangani Private Healthcare"; desc = "Profile of Dr Sophie Laurent, clinical psychologist."; body = "consultant-sophie-laurent.html" },
  @{ file = "consultant-joseph-mensah.html"; page = "consultants"; title = "Dr Joseph Mensah | Elangani Private Healthcare"; desc = "Profile of Dr Joseph Mensah, clinical psychologist."; body = "consultant-joseph-mensah.html" },
  @{ file = "consultant-elena-vasquez.html"; page = "consultants"; title = "Dr Elena Vasquez | Elangani Private Healthcare"; desc = "Profile of Dr Elena Vasquez, clinical psychologist for older adults."; body = "consultant-elena-vasquez.html" },
  @{ file = "consultant-priya-nair.html"; page = "consultants"; title = "Priya Nair | Elangani Private Healthcare"; desc = "Profile of Priya Nair, mental health nurse in the neuromodulation suite."; body = "consultant-priya-nair.html" },
  @{ file = "consultant-claire-bennett.html"; page = "consultants"; title = "Claire Bennett | Elangani Private Healthcare"; desc = "Profile of Claire Bennett, receptionist at Grove House."; body = "consultant-claire-bennett.html" },
  @{ file = "consultant-anita-desai.html"; page = "consultants"; title = "Anita Desai | Elangani Private Healthcare"; desc = "Profile of Anita Desai, business manager for private healthcare."; body = "consultant-anita-desai.html" },
  @{ file = "referrers.html"; page = "referrers"; title = "Referrers | Elangani Private Healthcare"; desc = "How GPs and other services can refer adults and older adults for private mental health care."; body = "referrers.html" },
  @{ file = "contact.html"; page = "contact"; title = "Contact us | Elangani Private Healthcare"; desc = "Contact the private office at Elangani Mental Health Trust."; body = "contact.html" },
  @{ file = "privacy.html"; page = "privacy"; title = "Privacy | Elangani Private Healthcare"; desc = "Privacy information for the demonstration website and for clinical records in a live service."; body = "privacy.html" }
)
foreach ($p in $pages) {
  $body = [System.IO.File]::ReadAllText((Join-Path $root "src\pages\$($p.body)"))
  $html = $prefix.Replace("%%TITLE%%", $p.title).Replace("%%DESC%%", $p.desc).Replace("%%PAGE%%", $p.page) + $body + $suffix
  $out = Join-Path $root $p.file
  [System.IO.File]::WriteAllText($out, $html)
  Write-Output $p.file
}
