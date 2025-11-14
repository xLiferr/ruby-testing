# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
#puts "Creando roles..."
#Role.create!(name: "admin")
#Role.create!(name: "repartidor")
#Role.create!(name: "supervisor")
#puts "Roles creados!"
# --- Limpieza (para poder correrlo múltiples veces) ---
#puts "Limpiando base de datos de Regiones y Comunas..."
# Debemos eliminar a los "hijos" (Comunas) primero
#Comuna.destroy_all
#Region.destroy_all
#puts "Base de datos limpia."

# --- Creación de Roles (lo que ya teníamos) ---
#puts "Creando roles..."
#Role.find_or_create_by!(name: "admin")
#Role.find_or_create_by!(name: "repartidor")
#Role.find_or_create_by!(name: "supervisor")
#puts "Roles listos!"


# --- Datos de Regiones y Comunas de Chile ---
# Estos son los datos de tu JSON, adaptados a un Hash de Ruby
#data_chile = {
#  "regiones" => [
#    { "region" => "Arica y Parinacota", "comunas" => ["Arica", "Camarones", "Putre", "General Lagos"] },
#    { "region" => "Tarapacá", "comunas" => ["Iquique", "Alto Hospicio", "Pozo Almonte", "Camiña", "Colchane", "Huara", "Pica"] },
#    { "region" => "Antofagasta", "comunas" => ["Antofagasta", "Mejillones", "Sierra Gorda", "Taltal", "Calama", "Ollagüe", "San Pedro de Atacama", "Tocopilla", "María Elena"] },
#    { "region" => "Atacama", "comunas" => ["Copiapó", "Caldera", "Tierra Amarilla", "Chañaral", "Diego de Almagro", "Vallenar", "Alto del Carmen", "Freirina", "Huasco"] },
#    { "region" => "Coquimbo", "comunas" => ["La Serena", "Coquimbo", "Andacollo", "La Higuera", "Paiguano", "Vicuña", "Illapel", "Canela", "Los Vilos", "Salamanca", "Ovalle", "Combarbalá", "Monte Patria", "Punitaqui", "Río Hurtado"] },
#   { "region" => "Valparaíso", "comunas" => ["Valparaíso", "Casablanca", "Concón", "Juan Fernández", "Puchuncaví", "Quintero", "Viña del Mar", "Isla de Pascua", "Los Andes", "Calle Larga", "Rinconada", "San Esteban", "La Ligua", "Cabildo", "Papudo", "Petorca", "Zapallar", "Quillota", "Calera", "Hijuelas", "La Cruz", "Nogales", "San Antonio", "Algarrobo", "Cartagena", "El Quisco", "El Tabo", "Santo Domingo", "San Felipe", "Catemu", "Llaillay", "Panquehue", "Putaendo", "Santa María", "Quilpué", "Limache", "Olmué", "Villa Alemana"] },
#    { "region" => "Región del Libertador Gral. Bernardo O’Higgins", "comunas" => ["Rancagua", "Codegua", "Coinco", "Coltauco", "Doñihue", "Graneros", "Las Cabras", "Machalí", "Malloa", "Mostazal", "Olivar", "Peumo", "Pichidegua", "Quinta de Tilcoco", "Rengo", "Requínoa", "San Vicente", "Pichilemu", "La Estrella", "Litueche", "Marchihue", "Navidad", "Paredones", "San Fernando", "Chépica", "Chimbarongo", "Lolol", "Nancagua", "Palmilla", "Peralillo", "Placilla", "Pumanque", "Santa Cruz"] },
#    { "region" => "Región del Maule", "comunas" => ["Talca", "Constitución", "Curepto", "Empedrado", "Maule", "Pelarco", "Pencahue", "Río Claro", "San Clemente", "San Rafael", "Cauquenes", "Chanco", "Pellue", "Curicó", "Hualañé", "Licantén", "Molina", "Rauco", "Romeral", "Sagrada Familia", "Teno", "Vichquén", "Linares", "Colbún", "Longaví", "Parral", "Retiro", "San Javier", "Villa Alegre", "Yerbas Buenas"] },
#    { "region" => "Región de Ñuble", "comunas" => ["Cobquecura", "Coelemu", "Ninhue", "Portezuelo", "Quirihue", "Ránquil", "Treguaco", "Bulnes", "Chillán Viejo", "Chillán", "El Carmen", "Pemuco", "Pinto", "Quillón", "San Ignacio", "Yungay", "Coihueco", "Ñiquén", "San Carlos", "San Fabián", "San Nicolás"] },
#    { "region" => "Región del Biobío", "comunas" => ["Concepción", "Coronel", "Chiguayante", "Florida", "Hualqui", "Lota", "Penco", "San Pedro de la Paz", "Santa Juana", "Talcahuano", "Tomé", "Hualpén", "Lebu", "Arauco", "Cañete", "Contulmo", "Curanilahue", "Los Álamos", "Tirúa", "Los Ángeles", "Antuco", "Cabrero", "Laja", "Mulchén", "Nacimiento", "Negrete", "Quilaco", "Quilleco", "San Rosendo", "Santa Bárbara", "Tucapel", "Yumbel", "Alto Biobío"] },
#    { "region" => "Región de la Araucanía", "comunas" => ["Temuco", "Carahue", "Cunco", "Curarrehue", "Freire", "Galvarino", "Gorbea", "Lautaro", "Loncoche", "Melipeuco", "Nueva Imperial", "Padre las Casas", "Perquenco", "Pitrufquén", "Pucón", "Saavedra", "Teodoro Schmidt", "Toltén", "Vilcún", "Villarrica", "Cholchol", "Angol", "Collipulli", "Curacautín", "Ercilla", "Lonquimay", "Los Sauces", "Lumaco", "Purén", "Renaico", "Traiguén", "Victoria"] },
#    { "region" => "Región de Los Ríos", "comunas" => ["Valdivia", "Corral", "Lanco", "Los Lagos", "Máfil", "Mariquina", "Paillaco", "Panguipulli", "La Unión", "Futrono", "Lago Ranco", "Río Bueno"] },
#    { "region" => "Región de Los Lagos", "comunas" => ["Puerto Montt", "Calbuco", "Cochamó", "Fresia", "Frutillar", "Los Muermos", "Llanquihue", "Maullín", "Puerto Varas", "Castro", "Ancud", "Chonchi", "Curaco de Vélez", "Dalcahue", "Puqueldón", "Queilén", "Quellón", "Quemchi", "Quinchao", "Osorno", "Puerto Octay", "Purranque", "Puyehue", "Río Negro", "San Juan de la Costa", "San Pablo", "Chaitén", "Futaleufú", "Hualaihué", "Palena"] },
#    { "region" => "Región Aisén del Gral. Carlos Ibáñez del Campo", "comunas" => ["Coihaique", "Lago Verde", "Aisén", "Cisnes", "Guaitecas", "Cochrane", "O’Higgins", "Tortel", "Chile Chico", "Río Ibáñez"] },
#    { "region" => "Región de Magallanes y de la Antártica Chilena", "comunas" => ["Punta Arenas", "Laguna Blanca", "Río Verde", "San Gregorio", "Cabo de Hornos (Ex Navarino)", "Antártica", "Porvenir", "Primavera", "Timaukel", "Natales", "Torres del Paine"] },
#    { "region" => "Región Metropolitana de Santiago", "comunas" => ["Cerrillos", "Cerro Navia", "Conchalí", "El Bosque", "Estación Central", "Huechuraba", "Independencia", "La Cisterna", "La Florida", "La Granja", "La Pintana", "La Reina", "Las Condes", "Lo Barnechea", "Lo Espejo", "Lo Prado", "Macul", "Maipú", "Ñuñoa", "Pedro Aguirre Cerda", "Peñalolén", "Providencia", "Pudahuel", "Quilicura", "Quinta Normal", "Recoleta", "Renca", "Santiago", "San Joaquín", "San Miguel", "San Ramón", "Vitacura", "Puente Alto", "Pirque", "San José de Maipo", "Colina", "Lampa", "Tiltil", "San Bernardo", "Buin", "Calera de Tango", "Paine", "Melipilla", "Alhué", "Curacaví", "María Pinto", "San Pedro", "Talagante", "El Monte", "Isla de Maipo", "Padre Hurtado", "Peñaflor"] }
#  ]
#}

# --- Bucle de Creación ---
#puts "Poblando Regiones y Comunas de Chile..."

#data_chile["regiones"].each do |region_data|
  # 1. Crea la Región
#  region = Region.create!(name: region_data["region"])
  
  # 2. Itera sobre sus comunas y créalas, asociándolas a la región
#  region_data["comunas"].each do |comuna_name|
#    region.comunas.create!(name: comuna_name)
#  end
#end

#puts "¡Población completada!"
#puts "Total Regiones creadas: #{Region.count}"
#puts "Total Comunas creadas: #{Comuna.count}"

puts "Creando Roles..."
admin_role = Role.find_or_create_by!(name: "admin")
repartidor_role = Role.find_or_create_by!(name: "repartidor")
Role.find_or_create_by!(name: "supervisor")
puts "Roles listos."

puts "Limpiando datos antiguos (Entregas, Boletas, Direcciones, Clientes)..."
Delivery.destroy_all
Invoice.destroy_all
Address.destroy_all
Client.destroy_all
# Opcional: Limpiamos solo los usuarios que son repartidores
User.where(role: repartidor_role).destroy_all
puts "Datos antiguos eliminados."

# --- 2. POBLADO MASIVO CON FAKER ---
puts "Iniciando poblado masivo con Faker..."

# --- Usuarios (Repartidores) ---
# ¡OJO! Asegúrate de que estos emails coincidan con los que ya tienes
# si quieres que 'find_or_create_by!' los encuentre y no los duplique.
# Si tus emails son diferentes, cámbialos aquí.
User.find_or_create_by!(email: "dibiridap@gmail.com") do |user|
  user.name = "Admin"
  user.password = "Admin123."
  user.role = admin_role
end

repartidor1 = User.find_or_create_by!(email: "repartidor1@ejemplo.com") do |user|
  user.name = "Repartidor 1"
  user.password = "password123"
  user.role = repartidor_role
end

repartidor2 = User.find_or_create_by!(email: "repartidor2@ejemplo.com") do |user|
  user.name = "Javier Morales"
  user.password = "password123"
  user.role = repartidor_role
end

repartidor3 = User.find_or_create_by!(email: "repartidor3@ejemplo.com") do |user|
  user.name = "Carolina Soto"
  user.password = "password123"
  user.role = repartidor_role
end

repartidores = [repartidor1, repartidor2, repartidor3]
puts "Usuarios creados o encontrados: #{User.count}"

# --- Clientes y Direcciones ---
puts "Creando 20 Clientes y sus Direcciones..."
# Limpiamos solo los datos de prueba anteriores
#Client.destroy_all # Esto borrará a Caszely, pero es más fácil para un 'seed' limpio
# Si no quieres borrar a Caszely, comenta la línea de arriba

all_clients = []
comunas = Comuna.order("RANDOM()").limit(30) # Tomamos 30 comunas al azar

20.times do
  client = Client.create!(
    name: Faker::Company.name,
    rut: "#{Faker::Number.number(digits: 8)}-#{Faker::Number.digit}"
  )
  all_clients << client

  # A cada cliente le creamos 1 o 2 direcciones
  rand(1..2).times do
    Address.create!(
      client: client,
      comuna: comunas.sample, # Una comuna al azar de las 30
      conjunto_residencial: Faker::Address.street_name,
      detalle: "Of. #{Faker::Address.building_number}"
    )
  end
end
puts "Clientes creados: #{Client.count}"
puts "Direcciones creadas: #{Address.count}"

# --- Boletas (Invoices) y Entregas (Deliveries) ---
puts "Creando 50 Boletas (algunas pendientes, otras entregadas)..."
#Invoice.destroy_all # Limpiamos boletas y entregas viejas
#Delivery.destroy_all

50.times do
  client = all_clients.sample
  address = client.addresses.sample
  repartidor = repartidores.sample

  invoice = Invoice.create!(
    client: client,
    address: address,
    user: repartidor, # Asignado al repartidor
    monto: Faker::Number.between(from: 15000, to: 100000),
    fecha_vencimiento: Faker::Date.forward(days: 30),
    status: "pendiente" # Todas empiezan pendientes
  )

  # Simulemos que ~40% de las boletas ya se entregaron
  if rand(1..10) <= 4
    Delivery.create!(
      invoice: invoice,
      user: repartidor,
      recipient_name: Faker::Name.name,
      recipient_rut: "#{Faker::Number.number(digits: 8)}-#{Faker::Number.digit}", # Con el nuevo campo
      delivered_at: Faker::Time.backward(days: 5)
    )
    # Actualizar la boleta
    invoice.update!(status: "entregada")
  end
end
puts "Boletas creadas: #{Invoice.count}"
puts "Entregas creadas: #{Delivery.count}"

puts "--- ¡Poblado de datos de prueba completado! ---"