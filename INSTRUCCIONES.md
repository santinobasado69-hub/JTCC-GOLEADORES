# JTCC-GOLEADORES ⚽

Página pública de goleadores con diseño blanco, verde en detalles y separadores grises. El público puede consultar el ranking; solo el correo administrador puede modificarlo.

## Archivos
- `index.html`: la página.
- `supabase.sql`: tabla y permisos seguros (RLS).

## 1. Crear la base de datos
1. Entrá en https://supabase.com/ y creá un proyecto.
2. Abrí **SQL Editor**, pegá el contenido de `supabase.sql` y ejecutalo.
3. Antes de ejecutarlo, cambiá `admin@tudominio.com` por el correo que vas a usar para administrar.
4. En **Authentication > Users**, creá/invitá el usuario con ese correo y definí su contraseña. No habilites el registro público de usuarios.

## 2. Conectar la página
1. En Supabase, abrí **Project Settings > API** (o **Data API** según la versión).
2. Copiá el **Project URL** y la clave pública **anon / publishable**. Nunca uses la `service_role` ni una clave secreta en la página.
3. En `index.html`, reemplazá:
   - `PEGÁ_ACÁ_TU_PROJECT_URL`
   - `PEGÁ_ACÁ_TU_ANON_PUBLIC_KEY`

## 3. Publicar gratis con GitHub Pages
1. Creá un repositorio en GitHub, por ejemplo `jtcc-goleadores`.
2. Subí `index.html` a la raíz del repositorio.
3. En **Settings > Pages**, elegí **Deploy from a branch**, rama `main`, carpeta `/ (root)` y guardá.
4. GitHub te dará una dirección pública para compartir.

## Cómo administrarlo
Abrí la página pública, tocá **Acceso administrador** e ingresá con el correo y contraseña creados en Supabase. Después podés agregar jugadores, sumar/restar goles y eliminar jugadores.

## Seguridad
- El ranking es público en lectura.
- La base de datos aplica Row Level Security: solo el correo administrador indicado en el SQL puede escribir.
- La clave pública de Supabase puede estar en el HTML; está protegida por las políticas RLS.
- Nunca publiques una contraseña ni una clave `service_role`.
