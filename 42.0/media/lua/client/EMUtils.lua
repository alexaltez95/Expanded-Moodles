-- GET PLAYER BODY FROM STRING
function EMgetPlayerBodyPartFromString(bodyDamage, bodyPartString)
    local bodyPartAux = BodyPartType.FromString(bodyPartString)
    local playerBodyPart = bodyDamage:getBodyPart(bodyPartAux)
    return playerBodyPart
end