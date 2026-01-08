//
//  Sketch.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//

import UIKit

struct Sketch: Equatable {
    let id: String
    var name: String?
    var image: UIImage?
    var isFavorite: Bool
    var drawDuration: DrawDuration?
    var category: SketchCategory?
    let type: SketchType
    let date: Date
    
    init(
        id: String = UUID().uuidString,
        name: String? = nil,
        image: UIImage? = nil,
        isFavorite: Bool = false,
        drawDuration: DrawDuration? = nil,
        category: SketchCategory? = nil,
        date: Date = Date(),
        type: SketchType = .uploaded
    ) {
        self.id = id
        self.name = name
        self.image = image
        self.isFavorite = isFavorite
        self.drawDuration = drawDuration
        self.category = category
        self.date = date
        self.type = type
    }
    
    init?(mo: SketchMO) {
        guard
            let id = mo.id,
            let date = mo.date,
            let typeStr = mo.typeStr,
            let type = SketchType(rawValue: typeStr)
        else { return nil }
        
        self.id = id
        self.date = date
        self.type = type
        self.isFavorite = mo.isFavorite
    }
    
    static let inApp: [Sketch] = [
        Sketch(id: .Sketch.portrait_of_anime_guy, name: .Sketch.portrait_of_anime_guy, image: .portraitOfAnAnimeGuy, drawDuration: .hard, category: .anime, type: .inApp),
        Sketch(id: .Sketch.cute_anime_girl, name: .Sketch.cute_anime_girl, image: .cuteAnimeGirl, drawDuration: .hard, category: .anime, type: .inApp),
        Sketch(id: .Sketch.schoolgirl_portrait, name: .Sketch.schoolgirl_portrait, image: .schoolgirlPortrait, drawDuration: .hard, category: .anime, type: .inApp),
        Sketch(id: .Sketch.schoolgirl, name: .Sketch.schoolgirl, image: .schoolgirl, drawDuration: .hard, category: .anime, type: .inApp),
        Sketch(id: .Sketch.nice_girl, name: .Sketch.nice_girl, image: .niceGirl, drawDuration: .hard, category: .anime, type: .inApp),
        Sketch(id: .Sketch.anime_cute_girl, name: .Sketch.anime_cute_girl, image: .animeCuteGirl, drawDuration: .medium, category: .anime, type: .inApp),
        Sketch(id: .Sketch.one_punch_man, name: .Sketch.one_punch_man, image: .onePunchMan, drawDuration: .easy, category: .anime, type: .inApp),
        Sketch(id: .Sketch.chainsaw_man, name: .Sketch.chainsaw_man, image: .chainsawMan, drawDuration: .medium, category: .anime, type: .inApp),
        Sketch(id: .Sketch.eren_yeager, name: .Sketch.eren_yeager, image: .erenYeager, drawDuration: .hard, category: .anime, type: .inApp),
        Sketch(id: .Sketch.kaneki, name: .Sketch.kaneki, image: .kaneki, drawDuration: .medium, category: .anime, type: .inApp),
        
        Sketch(id: .Sketch.fairy, name: .Sketch.fairy, image: .fairy, drawDuration: .medium, category: .chibi, type: .inApp),
        Sketch(id: .Sketch.boy_in_cat_costume, name: .Sketch.boy_in_cat_costume, image: .aBoyInACatCostume, drawDuration: .medium, category: .chibi, type: .inApp),
        Sketch(id: .Sketch.naruto, name: .Sketch.naruto, image: .naruto, drawDuration: .easy, category: .chibi, type: .inApp),
        Sketch(id: .Sketch.gaara, name: .Sketch.gaara, image: .gaara, drawDuration: .easy, category: .chibi, type: .inApp),
        Sketch(id: .Sketch.little_witch, name: .Sketch.little_witch, image: .theLittleWitch, drawDuration: .medium, category: .chibi, type: .inApp),
        Sketch(id: .Sketch.cute_girl, name: .Sketch.cute_girl, image: .cuteGirl, drawDuration: .medium, category: .chibi, type: .inApp),
        Sketch(id: .Sketch.harry_potter, name: .Sketch.harry_potter, image: .harryPotter, drawDuration: .medium, category: .chibi, type: .inApp),
        Sketch(id: .Sketch.spider_man, name: .Sketch.spider_man, image: .spiderMan, drawDuration: .easy, category: .chibi, type: .inApp),

        Sketch(id: .Sketch.girl_with_headphones, name: .Sketch.girl_with_headphones, image: .girlWithHeadphones, drawDuration: .medium, category: .people, type: .inApp),
        Sketch(id: .Sketch.guy_in_hoodie, name: .Sketch.guy_in_hoodie, image: .theGuyInTheHoodie, drawDuration: .medium, category: .people, type: .inApp),
        Sketch(id: .Sketch.girl_contour_portrait, name: .Sketch.girl_contour_portrait, image: .girlContourPortrait, drawDuration: .easy, category: .people, type: .inApp),
        Sketch(id: .Sketch.guy_contour_portrait, name: .Sketch.guy_contour_portrait, image: .guyContourPortrait, drawDuration: .easy, category: .people, type: .inApp),
        Sketch(id: .Sketch.girl_with_eyes_closed, name: .Sketch.girl_with_eyes_closed, image: .theGirlWithHerEyesClosed, drawDuration: .medium, category: .people, type: .inApp),
        Sketch(id: .Sketch.guy_with_eyes_closed, name: .Sketch.guy_with_eyes_closed, image: .theGuyWithHisEyesClosed, drawDuration: .medium, category: .people, type: .inApp),
        Sketch(id: .Sketch.girl, name: .Sketch.girl, image: .girl, drawDuration: .easy, category: .people, type: .inApp),
        Sketch(id: .Sketch.boy, name: .Sketch.boy, image: .boy, drawDuration: .easy, category: .people, type: .inApp),

        Sketch(id: .Sketch.cute_cactus, name: .Sketch.cute_cactus, image: .cuteCactus, drawDuration: .medium, category: .cute, type: .inApp),
        Sketch(id: .Sketch.space, name: .Sketch.space, image: .space, drawDuration: .medium, category: .cute, type: .inApp),
        Sketch(id: .Sketch.cute_puppy, name: .Sketch.cute_puppy, image: .cutePuppy, drawDuration: .medium, category: .cute, type: .inApp),
        Sketch(id: .Sketch.cute_rabbit, name: .Sketch.cute_rabbit, image: .cuteRabbit, drawDuration: .easy, category: .cute, type: .inApp),
        Sketch(id: .Sketch.cute_buns, name: .Sketch.cute_buns, image: .cuteBuns, drawDuration: .medium, category: .cute, type: .inApp),
        Sketch(id: .Sketch.ice_cream, name: .Sketch.ice_cream, image: .iceCream, drawDuration: .medium, category: .cute, type: .inApp),
        Sketch(id: .Sketch.peaches, name: .Sketch.peaches, image: .peaches, drawDuration: .easy, category: .cute, type: .inApp),
        Sketch(id: .Sketch.coffee_with_donut, name: .Sketch.coffee_with_donut, image: .coffeeWithADonut, drawDuration: .easy, category: .cute, type: .inApp),

        Sketch(id: .Sketch.kitty, name: .Sketch.kitty, image: .kitty, drawDuration: .easy, category: .animals, type: .inApp),
        Sketch(id: .Sketch.cute_cat, name: .Sketch.cute_cat, image: .cuteCat, drawDuration: .easy, category: .animals, type: .inApp),
        Sketch(id: .Sketch.corgi, name: .Sketch.corgi, image: .corgi, drawDuration: .medium, category: .animals, type: .inApp),
        Sketch(id: .Sketch.akita_inu, name: .Sketch.akita_inu, image: .akitaInu, drawDuration: .medium, category: .animals, type: .inApp),
        Sketch(id: .Sketch.realistic_cat, name: .Sketch.realistic_cat, image: .realisticCat, drawDuration: .medium, category: .animals, type: .inApp),
        Sketch(id: .Sketch.cat, name: .Sketch.cat, image: .cat, drawDuration: .medium, category: .animals, type: .inApp),
        Sketch(id: .Sketch.puppy, name: .Sketch.puppy, image: .puppy, drawDuration: .easy, category: .animals, type: .inApp),
        Sketch(id: .Sketch.little_puppy, name: .Sketch.little_puppy, image: .littleCutePuppy, drawDuration: .easy, category: .animals, type: .inApp),
        Sketch(id: .Sketch.fox, name: .Sketch.fox, image: .fox, drawDuration: .easy, category: .animals, type: .inApp),
        Sketch(id: .Sketch.bear, name: .Sketch.bear, image: .bear, drawDuration: .easy, category: .animals, type: .inApp),
        Sketch(id: .Sketch.piggy, name: .Sketch.piggy, image: .piggy, drawDuration: .easy, category: .animals, type: .inApp),
        Sketch(id: .Sketch.little_cat, name: .Sketch.little_cat, image: .littleCat, drawDuration: .easy, category: .animals, type: .inApp),

        Sketch(id: .Sketch.branches_of_monstera, name: .Sketch.branches_of_monstera, image: .branchesOfMonstera, drawDuration: .medium, category: .plants, type: .inApp),
        Sketch(id: .Sketch.indoor_potted_plant, name: .Sketch.indoor_potted_plant, image: .indoorPottedPlant, drawDuration: .medium, category: .plants, type: .inApp),
        Sketch(id: .Sketch.cactus, name: .Sketch.cactus, image: .cactus, drawDuration: .easy, category: .plants, type: .inApp),
        Sketch(id: .Sketch.monster, name: .Sketch.monster, image: .theMonster, drawDuration: .medium, category: .plants, type: .inApp),
        Sketch(id: .Sketch.tulips, name: .Sketch.tulips, image: .tulips, drawDuration: .medium, category: .plants, type: .inApp),
        Sketch(id: .Sketch.detailed_orchids, name: .Sketch.detailed_orchids, image: .detailedOrchids, drawDuration: .medium, category: .plants, type: .inApp),
        Sketch(id: .Sketch.orchid_branch, name: .Sketch.orchid_branch, image: .orchidBranch, drawDuration: .medium, category: .plants, type: .inApp),
        Sketch(id: .Sketch.orchid, name: .Sketch.orchid, image: .orchid, drawDuration: .easy, category: .plants, type: .inApp)
    ]
}
