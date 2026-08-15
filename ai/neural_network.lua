-- NeuralNetwork Module
local NeuralNetwork = {initialized = false}
function NeuralNetwork.init() NeuralNetwork.initialized = true _G.CheatUtils.info("NeuralNetwork initialized") return true end
_G.CheatSystem.registerModule("NeuralNetwork", NeuralNetwork)
return NeuralNetwork
