# -------------------------
# CATEGORIES DE COMPETENCES
# -------------------------
categories = [
  { name: "Langages & Frameworks", order_number: 1 },
  { name: "Frontend", order_number: 2 },
  { name: "Bases de données & Outils", order_number: 3 }
]

categories.each do |cat|
  Category.create!(cat)
end

# -------------------------
# COMPETENCES
# -------------------------
skills = [
  { name: "Laravel", category_name: "Langages & Frameworks", percent: 90 },
  { name: "Ruby on Rails", category_name: "Langages & Frameworks", percent: 80 },
  { name: "Django", category_name: "Langages & Frameworks", percent: 70 },
  { name: "PHP", category_name: "Langages & Frameworks", percent: 90 },
  { name: "JavaScript", category_name: "Langages & Frameworks", percent: 85 },
  { name: "Python", category_name: "Langages & Frameworks", percent: 75 },
  { name: "Java", category_name: "Langages & Frameworks", percent: 70 },
  { name: "Ruby", category_name: "Langages & Frameworks", percent: 80 },

  { name: "HTML/CSS", category_name: "Frontend", percent: 95 },
  { name: "Bootstrap", category_name: "Frontend", percent: 90 },
  { name: "Tailwind CSS", category_name: "Frontend", percent: 85 },
  { name: "Vue.js", category_name: "Frontend", percent: 80 },
  { name: "React", category_name: "Frontend", percent: 75 },

  { name: "MySQL", category_name: "Bases de données & Outils", percent: 90 },
  { name: "SQL", category_name: "Bases de données & Outils", percent: 85 },
  { name: "WINDEV", category_name: "Bases de données & Outils", percent: 80 },
  { name: "Git", category_name: "Bases de données & Outils", percent: 80 },
  { name: "API REST", category_name: "Bases de données & Outils", percent: 85 }
]

skills.each do |skill|
  category = Category.find_by(name: skill[:category_name])
  unless category
    puts "⚠️  La catégorie #{skill[:category_name]} n'existe pas pour la compétence #{skill[:name]}, skipping..."
    next
  end

  Skill.create!(
    name: skill[:name],
    category: category,
    percent: skill[:percent]
  )
end

# -------------------------
# PROJETS
# -------------------------
projects = [
  {
    title: "Système de Gestion UST-NIGER",
    description: "Plateforme complète de gestion des inscriptions, versements, notes, bulletins et diplômes. Opérationnelle depuis 2 ans.",
    stack: "WINDEV, SQL",
    image_url: "",
    link: "#",
    published: true
  },
  {
    title: "Gestion du Personnel IEFA/NY3",
    description: "Logiciel de gestion complète du personnel pour l'Inspection des Enseignements Franco-Arabe Niamey 3.",
    stack: "WINDEV, MySQL",
    image_url: "",
    link: "#",
    published: true
  },
  {
    title: "Gestion des Courriers - Ministère",
    description: "Application de gestion des courriers pour la Direction de la Législation du Ministère des Finances.",
    stack: "Access, VBA",
    image_url: "",
    link: "#",
    published: true
  },
  {
    title: "Système SOLANI",
    description: "Système d'information complet pour la Société de Lait du Niger avec gestion de production et ventes.",
    stack: "Laravel, MySQL, Bootstrap",
    image_url: "",
    link: "#",
    published: true
  },
  {
    title: "LA LAITERIE DU SAHEL",
    description: "Logiciel de gestion intégrale de la production à la vente pour une laiterie moderne.",
    stack: "PHP, MySQL, JavaScript",
    image_url: "",
    link: "#",
    published: true
  },
  {
    title: "Formation IFutur",
    description: "Formation intensive en développement web moderne avec les dernières technologies frontend et backend.",
    stack: "Vue.js, React, Node.js",
    image_url: "",
    link: "#",
    published: true
  }
]

projects.each do |proj|
  Project.create!(proj)
end

# -------------------------
# EXPERIENCES PROFESSIONNELLES
# -------------------------
experiences = [
  {
    title: "Chef Service Informatique",
    company: "UST-NIGER",
    start_date: "Oct 2024",
    end_date: "Aujourd'hui",
    description: "Développement et maintenance d'un système complet de gestion scolaire incluant inscriptions, versements, notes, bulletins et génération automatique de diplômes. Solution performante utilisée quotidiennement.",
    position_order: 1
  },
  {
    title: "Formation Développement Web",
    company: "IFutur",
    start_date: "Fév 2025",
    end_date: "Juil 2025",
    description: "Formation intensive en développement web moderne avec focus sur les frameworks JavaScript (Vue.js, React), Node.js et les meilleures pratiques de développement full-stack.",
    position_order: 2
  },
  {
    title: "Stagiaire",
    company: "INS-NIGER",
    start_date: "Oct 2023",
    end_date: "Avr 2024",
    description: "Conception d'un logiciel avec WINDEV 25 pour la gestion complète des scolarités (inscriptions, versements, bulletins) pour l'Université des Sciences et Technologies du Niger.",
    position_order: 3
  },
  {
    title: "Volontaire",
    company: "IEFA/NY3",
    start_date: "Sep 2022",
    end_date: "Jan 2023",
    description: "Conception d'un logiciel de gestion du personnel pour l'Inspection des Enseignements Franco-Arabe Niamey 3. Développement complet de A à Z.",
    position_order: 4
  },
  {
    title: "Stagiaire",
    company: "Ministère des Finances",
    start_date: "Jan 2020",
    end_date: "Avr 2020",
    description: "Conception d'une application Access pour la gestion efficace des courriers de la Direction de la Législation. Automatisation du suivi et de l'archivage.",
    position_order: 5
  }
]

experiences.each do |exp|
  Experience.create!(exp)
end

# -------------------------
# FORMATIONS
# -------------------------
educations = [
  {
    degree: "Master 2 - Génie Logiciel",
    school: "IAT Niamey",
    start_year: "2024",
    end_year: "2025",
    description: ""
  },
  {
    degree: "Master 1 - Génie Logiciel",
    school: "IAT Niamey",
    start_year: "2023",
    end_year: "2024",
    description: ""
  },
  {
    degree: "Licence - Génie Informatique",
    school: "UST-NIGER • Mention Bien",
    start_year: "2020",
    end_year: "2023",
    description: ""
  },
  {
    degree: "BAC PRO - Informatique de Gestion",
    school: "CET-ASNI Niamey",
    start_year: "2019",
    end_year: "2020",
    description: ""
  }
]

educations.each do |edu|
  Education.create!(edu)
end

puts "✅ Seed terminé : #{Category.count} catégories, #{Skill.count} compétences, #{Project.count} projets, #{Experience.count} expériences, #{Education.count} formations."
