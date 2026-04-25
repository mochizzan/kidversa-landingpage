class AboutController < ApplicationController
  def index
    image_team = [
      {
        kategori: "Penasihat & Perancang Strategi",
        anggota: [
          {
            nama: "Dr. Bayu Rima Aditya, S.T., M.T. ",
            jabatan: "Technical Advisor",
            profile: "pak_bayu.png"
          },
          {
            nama: "Yudha Ginanjar S.T",
            jabatan: "Technical Advisor",
            profile: "pak_yudha.png"

          },
          {
            nama: "Yanuar Rahman, S.Ds., M.Ds.",
            jabatan: "Technical Advisor",
            profile: "pa_yanuar.png"
          },
          {
            nama: "Aditya Permadi M.T",
            jabatan: "Technical Advisor",
            profile: "pak_adit.png"
          },
          {
            nama: "Andrisyah M.Pd",
            jabatan: "Technical Advisor",
            profile: "bu_anis.png"
          },
          {
            nama: "Elin Herlina S.Pd",
            jabatan: "Technical Advisor",
            profile: "elin_h.png"
          }
        ]
      },
      {
        kategori: "Pelaksana Teknis",
        anggota: [
          {
            nama: "Aziizah Nurul Amini",
            jabatan: "CEO",
            profile: "aziizah.png"
          },
          {
            nama: "Anindia Agusta Ken Nadila",
            jabatan: "Administration & Operations",
            profile: "anin.png"
          },
          {
            nama: "Nadyatul Fakhirah",
            jabatan: "Marketing & Branding",
            profile: "nadya.png"
          },
          {
            nama: "Maharani",
            jabatan: "Content & Education",
            profile: "maharani.png"
          },
          {
            nama: "Atthariq Insanulhaq Supiana",
            jabatan: "Game Developer",
            profile: "thoriq.png"
          },
          {
            nama: "Mochamad Izzan Firasyansyah",
            jabatan: "Lead Web Developer",
            profile: "izzan.png"
          },
          {
            nama: "Fatih Mutrovin",
            jabatan: "UI/UX Designer",
            profile: "negan.png"
          },
          {
            nama: "Rayhan Avries Syifaul Azmi",
            jabatan: "Junior Web Developer",
            profile: "avries.png"
          }
        ]
      }
    ]

    data_image_team = image_team.map do |v|
        {
          kategori: v[:kategori],
          anggota: v[:anggota].map do |anggota|
            profile_path = anggota[:profile].blank? ? helpers.image_path("blank_profile.jpeg") : helpers.image_path("team/#{anggota[:profile]}")
            {
              nama: anggota[:nama],
              jabatan: anggota[:jabatan],
              image: profile_path
            }
          end
        }
    end

    render inertia: {
      data_image_team: data_image_team
    }
  end
end
