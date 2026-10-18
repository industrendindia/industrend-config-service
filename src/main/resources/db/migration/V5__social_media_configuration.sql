insert into industrendindia.app_config(config_key,config_value,is_secret,description) values
  ('social.google.endpoint','https://generativelanguage.googleapis.com/v1beta/interactions',false,'Google Gemini interactions endpoint'),
  ('social.google.model','gemini-3.1-flash-lite-image',false,'Google Flash Lite image-generation model'),
  ('social.google.api_key','',true,'Google AI Studio or Gemini API key used only by social-service'),
  ('social.meta.graph_version','v24.0',false,'Configurable Meta Graph API version'),
  ('social.meta.page_id','',false,'Facebook Page ID managed by Indus Trend'),
  ('social.meta.page_access_token','',true,'Long-lived Facebook Page access token')
on conflict(config_key) do nothing;
