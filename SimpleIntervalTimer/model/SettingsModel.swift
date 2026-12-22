import Foundation

struct SettingsModel {
    static let NUMBER_OF_ROUNDS_KEY: String = "NumberOfRounds"
    static let ROUND_DURATION_KEY: String = "RoundDuration"
    static let REST_DURATION_KEY: String = "RestDuration"
    static let WARNING_DURATION_KEY: String = "WarningDuration"
    
    static let DEFAULT_NUMBER_OF_ROUNDS: Int = 3
    static let DEFAULT_ROUND_DURATION: Duration = Duration.seconds(180)
    static let DEFAULT_REST_DURATION: Duration = Duration.seconds(60)
    static let DEFAULT_WARNING_DURATION: Duration = Duration.seconds(10)
    
    let numberOfRounds: Int
    let roundDuration: Duration
    let restDuration: Duration
    let warningDuration: Duration
    
    init(numberOfRounds: Int = 2, 
         roundDuration: Duration = Duration.seconds(5),
         restDuration: Duration = Duration.seconds(5),
         warningDuration: Duration = Duration.seconds(10)) {
        self.numberOfRounds = numberOfRounds
        self.roundDuration = roundDuration
        self.restDuration = restDuration
        self.warningDuration = warningDuration
    }
    
    static func load(from defaults: UserDefaults = .standard) -> SettingsModel {
        let rounds = defaults.integer(forKey: NUMBER_OF_ROUNDS_KEY)
        return SettingsModel(
            numberOfRounds: rounds != 0 ? rounds : DEFAULT_NUMBER_OF_ROUNDS,
            roundDuration: loadDuration(ROUND_DURATION_KEY, DEFAULT_ROUND_DURATION, from: defaults),
            restDuration: loadDuration(REST_DURATION_KEY, DEFAULT_REST_DURATION, from: defaults),
            warningDuration: loadDuration(WARNING_DURATION_KEY, DEFAULT_WARNING_DURATION, from: defaults))
    }
    
    func save(to defaults: UserDefaults = .standard) {
        defaults.set(numberOfRounds, forKey: SettingsModel.NUMBER_OF_ROUNDS_KEY)
        defaults.set(roundDuration.components.seconds, forKey: SettingsModel.ROUND_DURATION_KEY)
        defaults.set(restDuration.components.seconds, forKey: SettingsModel.REST_DURATION_KEY)
        defaults.set(warningDuration.components.seconds, forKey: SettingsModel.WARNING_DURATION_KEY)
    }
    
    // Zero is a valid saved value (no rest, alert off), so check that the key exists rather than the value.
    private static func loadDuration(_ key: String, _ defaultDuration: Duration, from defaults: UserDefaults) -> Duration {
        guard defaults.object(forKey: key) != nil else { return defaultDuration }
        return Duration.seconds(defaults.double(forKey: key))
    }
}
