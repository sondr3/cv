local statisk = require("statisk")

local site = {
    url = "https://cv.eons.io",
    title = "Sondre Aasemoen — CV",
}

-- The resume itself is exported from Cue by `mise //content:build`.
local locales = {
    {
        lang = "en",
        og_locale = "en_US",
        path = "/",
        out = "index.html",
        pdf = "/english.pdf",
        cv = statisk.json("content/english.json"),
        t = {
            title = "Sondre Aasemoen — CV",
            name = "English",
            about = "About",
            experience = "Experience",
            education = "Education",
            skills = "Skills",
            languages = "Languages",
            technologies = "Technologies",
            workflow = "Workflow",
            personal = "Personal",
            present = "present",
            download_pdf = "Download PDF",
            theme = "Theme",
            theme_light = "Light",
            theme_dark = "Dark",
            theme_system = "System",
        },
    },
    {
        lang = "no",
        og_locale = "nb_NO",
        path = "/no/",
        out = "no/index.html",
        pdf = "/norwegian.pdf",
        cv = statisk.json("content/norwegian.json"),
        t = {
            title = "Sondre Aasemoen — CV",
            name = "Norsk",
            about = "Om meg",
            experience = "Erfaring",
            education = "Utdanning",
            skills = "Ferdigheter",
            languages = "Språk",
            technologies = "Teknologier",
            workflow = "Arbeidsflyt",
            personal = "Personlig",
            present = "nå",
            download_pdf = "Last ned PDF",
            theme = "Tema",
            theme_light = "Lyst",
            theme_dark = "Mørkt",
            theme_system = "System",
        },
    },
}

for _, locale in ipairs(locales) do
    locale.url = site.url .. locale.path
end

-- One resume page per language, each linking to the other one.
local function per_locale()
    local outputs = {}
    for index, locale in ipairs(locales) do
        local other = locales[#locales - index + 1]
        table.insert(outputs, {
            out = locale.out,
            title = locale.t.title,
            context = {
                locale = locale,
                other = { lang = other.lang, path = other.path, name = other.t.name },
            },
        })
    end
    return outputs
end

return {
    site = site,
    author = { name = "Sondre Aasemoen" },
    config = {
        browsers = { "last 2 years and > .5%" },
    },
    data = { locales = locales },
    outputs = {
        statisk.copy("public/**"),
        statisk.template("resume.html"):each(per_locale),
        statisk.template("404.html"),
        statisk.template("sitemap.xml"):filter(function(page)
            return page.kind == "HTML" and page.out_path ~= "404.html"
        end),
    },
}
