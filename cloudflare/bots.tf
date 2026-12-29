resource "cloudflare_bot_management" "main" {
  zone_id = cloudflare_zone.main.id

  is_robots_txt_managed       = true
  bot_preference_sync_enabled = true
  cf_robots_variant           = "off"

  ai_training = "disallow"
  ai_user     = "only_on_ad_pages"
  aisearch    = "disabled"
  ai_agents = {
    anthropic_agent = "disabled"
    google_agent    = "disabled"
    instinct        = "disabled"
    muse            = "disabled"
    openai_agent    = "disabled"
  }

  ai_bots_protection        = "disabled"
  ai_bots_migration_opt_out = false
  content_bots_protection   = "disabled"
  crawler_protection        = "disabled"
  enable_js                 = false
  fight_mode                = false
}
