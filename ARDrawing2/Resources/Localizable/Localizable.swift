//
//  Localizable.swift
//  ARDrawing2
//
//  Created on 2.04.25.
//

import Foundation

extension String {
    var localized: String {
        return NSLocalizedString(self, comment: "")
    }
    
    enum TabBar {
        static var sketches: String { "sketches".localized }
        static var favorites: String { "favorites".localized }
    }
    
    enum SketchCategory {
        static var anime: String { "anime".localized }
        static var chibi: String { "chibi".localized }
        static var people: String { "people".localized }
        static var cute: String { "cute".localized }
        static var animals: String { "animals".localized }
        static var plants: String { "plants".localized }
    }
    
    enum Sketch {
        static var portrait_of_anime_guy: String { "portrait_of_anime_guy".localized }
        static var cute_anime_girl: String { "cute_anime_girl".localized }
        static var schoolgirl_portrait: String { "schoolgirl_portrait".localized }
        static var schoolgirl: String { "schoolgirl".localized }
        static var nice_girl: String { "nice_girl".localized }
        static var cute_girl: String { "cute_girl".localized }
        static var anime_cute_girl: String { "anime_cute_girl".localized }
        static var one_punch_man: String { "one_punch_man".localized }
        static var chainsaw_man: String { "chainsaw_man".localized }
        static var eren_yeager: String { "eren_yeager".localized }
        static var kaneki: String { "kaneki".localized }
        static var fairy: String { "fairy".localized }
        static var boy_in_cat_costume: String { "boy_in_cat_costume".localized }
        static var naruto: String { "naruto".localized }
        static var gaara: String { "gaara".localized }
        static var little_witch: String { "little_witch".localized }
        static var harry_potter: String { "harry_potter".localized }
        static var spider_man: String { "spider_man".localized }
        static var girl_with_headphones: String { "girl_with_headphones".localized }
        static var guy_in_hoodie: String { "guy_in_hoodie".localized }
        static var girl_contour_portrait: String { "girl_contour_portrait".localized }
        static var guy_contour_portrait: String { "guy_contour_portrait".localized }
        static var girl_with_eyes_closed: String { "girl_with_eyes_closed".localized }
        static var guy_with_eyes_closed: String { "guy_with_eyes_closed".localized }
        static var girl: String { "girl".localized }
        static var boy: String { "boy".localized }
        static var cute_cactus: String { "cute_cactus".localized }
        static var space: String { "space".localized }
        static var cute_puppy: String { "cute_puppy".localized }
        static var cute_rabbit: String { "cute_rabbit".localized }
        static var cute_buns: String { "cute_buns".localized }
        static var ice_cream: String { "ice_cream".localized }
        static var peaches: String { "peaches".localized }
        static var coffee_with_donut: String { "coffee_with_donut".localized }
        static var kitty: String { "kitty".localized }
        static var cute_cat: String { "cute_cat".localized }
        static var corgi: String { "corgi".localized }
        static var akita_inu: String { "akita_inu".localized }
        static var realistic_cat: String { "realistic_cat".localized }
        static var cat: String { "cat".localized }
        static var puppy: String { "puppy".localized }
        static var fox: String { "fox".localized }
        static var bear: String { "bear".localized }
        static var piggy: String { "piggy".localized }
        static var cat2: String { "cat2".localized }
        static var branches_of_monstera: String { "branches_of_monstera".localized }
        static var indoor_potted_plant: String { "indoor_potted_plant".localized }
        static var cactus: String { "cactus".localized }
        static var monster: String { "monster".localized }
        static var tulips: String { "tulips".localized }
        static var detailed_orchids: String { "detailed_orchids".localized }
        static var orchid_branch: String { "orchid_branch".localized }
        static var orchid: String { "orchid".localized }
        static var little_puppy: String { "little_puppy".localized }
        static var little_cat: String { "little_cat".localized }
    }
    
    enum Sketches {
        static var pro: String { "pro".localized }
    }
    
    enum Alert {
        static var sheetTitle: String { "sheetTitle".localized }
        static var camera: String { "camera".localized }
        static var gallery: String { "gallery".localized }
        static var cancel: String { "cancel".localized }
        static var settings: String { "settings".localized }
        static var photos_access_denied: String { "photos_access_denied".localized }
        static var enable_photos_access_in_settings: String { "enable_photos_access_in_settings".localized }
        static var oops: String { "oops".localized }
        static var something_went_wrong: String { "something_went_wrong".localized }
        static var success: String { "success".localized }
        static var try_again: String { "try_again".localized }
        static var ok: String { "ok".localized }
    }
    
    enum CameraPreview {
        static var opacity: String { "opacity".localized }
        static var zooming: String { "zooming".localized }
        static var camera: String { "camera".localized }
        static var grid: String { "grid".localized }
        static var hide: String { "hide".localized }
        static var open: String { "open".localized }
        static var canvas: String { "canvas".localized }
    }
    
    enum Preview {
        static var average_drawing_time: String { "average_drawing_time".localized }
        static var canvas: String { "canvas".localized }
        static var camera: String { "camera".localized }

    }
    
    enum Favorites {
        static var uploaded: String { "uploaded".localized }
        static var favorites: String { "favorites".localized }
        static var sketch_title: String { "sketch_title".localized }
        static var sketch_subtitle: String { "sketch_subtitle".localized }
        static var sketch_button: String { "sketch_button".localized }
        static var upload_title: String { "upload_title".localized }
        static var upload_subtitle: String { "upload_subtitle".localized }
        static var upload_button: String { "upload_button".localized }
    }
    
    enum Settings {
        static var contact_us: String { "contact_us".localized }
        static var rate_this_app: String { "rate_this_app".localized }
        static var share_app: String { "share_app".localized }
        static var camera_access: String { "camera_access".localized }
        static var terms_of_use: String { "terms_of_use".localized }
        static var privacy_policy: String { "privacy_policy".localized }
        static var settings: String { "settings".localized }
    }
    
    enum Onboarding {
        static var ob_btn_ttl: String { "ob_btn_ttl".localized }
        static var ob1_ttl: String { "ob1_ttl".localized }
        static var ob1_sttl: String { "ob1_sttl".localized }
        static var ob2_ttl: String { "ob2_ttl".localized }
        static var ob2_sttl: String { "ob2_sttl".localized }
        static var ob3_ttl: String { "ob3_ttl".localized }
        static var ob3_sttl: String { "ob3_sttl".localized }
        static var pw_ttl: String { "pw_ttl".localized }
        static var pw_switch_ttl: String { "pw_switch_ttl".localized }
        static var terms_ttl: String { "terms_ttl".localized }
        static var privacy: String { "privacy".localized }
        static var restore: String { "restore".localized }
        static var terms: String { "terms".localized }
        static var auto_renewable_cancel_anytime: String { "auto_renewable_cancel_anytime".localized }
        static var start_a_3_day_trial_and: String { "start_a_3_day_trial_and".localized }
        static var per_week: String { "per_week".localized }
        static var start_with_no_limits_just_for: String { "start_with_no_limits_just_for".localized }
        static var try_3_day_trial_then: String { "try_3_day_trial_then".localized }
        static var subscribe_for: String { "subscribe_for".localized }
    }
    
    enum App {
        static var rate_ttl: String { "rate_ttl".localized }
        static var rate_sttl: String { "rate_sttl".localized }
        static var unsubscribe_ttl: String { "unsubscribe_ttl".localized }
        static var unsubscribe_sttl: String { "unsubscribe_sttl".localized }
        static var help_ttl: String { "help_ttl".localized }
        static var help_sttl: String { "help_sttl".localized }
    }
}
