insert into industrendindia.app_config(config_key,config_value,is_secret,description) values
  ('social.fal.api_key','',true,'fal.ai key used only by social-service'),
  ('social.fal.model','fal-ai/nano-banana-2',false,'fal.ai text-to-image model'),
  ('social.fal.edit_model','fal-ai/nano-banana-2/edit',false,'fal.ai image-edit model for reference images'),
  ('social.fal.resolution','2K',false,'Generated image resolution'),
  ('social.fal.output_format','jpeg',false,'Generated image format')
on conflict(config_key) do nothing;
