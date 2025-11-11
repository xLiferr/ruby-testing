json.extract! invoice, :id, :client_id, :address_id, :monto, :fecha_vencimiento, :status, :created_at, :updated_at
json.url invoice_url(invoice, format: :json)
