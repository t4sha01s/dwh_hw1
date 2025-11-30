\c user_service_db;

-- users 
CREATE TABLE public.users ( 
		user_id SERIAL PRIMARY KEY,
		user_external_id UUID UNIQUE,
		email VARCHAR,
		first_name VARCHAR,
		last_name VARCHAR, 
		phone VARCHAR,
		date_of_birth DATE, 
		registration_date TIMESTAMP, 
		status VARCHAR,
		effective_from TIMESTAMP, 
		effective_to TIMESTAMP,
		is_current BOOLEAN,
		created_at TIMESTAMP,
		updated_at TIMESTAMP,
		created_by VARCHAR,  
		updated_by VARCHAR
);

-- user_addresses 
CREATE TABLE public.user_addresses (
		address_id SERIAL PRIMARY KEY, 
		address_external_id UUID UNIQUE, 
		user_external_id UUID REFERENCES public.users(user_external_id),
		address_type VARCHAR, 
		country VARCHAR,
		region VARCHAR,
		city VARCHAR,
		street_address VARCHAR,
		postal_code VARCHAR,
		apartment  VARCHAR,  
		is_default BOOLEAN,  
		effective_from TIMESTAMP, 
		effective_to TIMESTAMP, 
		is_current BOOLEAN,   
		created_at TIMESTAMP,  
		updated_at TIMESTAMP,  
		created_by VARCHAR, 
		updated_by VARCHAR
);



-- user_status_history 
CREATE TABLE public.user_status_history (
		history_id SERIAL PRIMARY KEY, 
		user_external_id UUID REFERENCES public.users(user_external_id),
		old_status VARCHAR,  
		new_status VARCHAR,
		change_reason VARCHAR,
		changed_at TIMESTAMP,
		changed_by VARCHAR,
		session_id VARCHAR,  
		ip_address VARCHAR,  
		user_agent TEXT
);