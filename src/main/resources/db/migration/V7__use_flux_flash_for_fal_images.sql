update industrendindia.app_config
set config_value = case config_key
  when 'social.fal.model' then 'fal-ai/flux-2/flash'
  when 'social.fal.edit_model' then 'fal-ai/flux-2/flash/edit'
  when 'social.fal.image_size' then 'square_hd'
  else config_value
end,
updated_at = clock_timestamp()
where config_key in ('social.fal.model','social.fal.edit_model','social.fal.image_size');

insert into industrendindia.app_config(config_key,config_value,is_secret,description)
values ('social.fal.image_size','square_hd',false,'FLUX output image size')
on conflict(config_key) do nothing;
