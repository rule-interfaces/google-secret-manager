import JSON
import JSON_Macros

extension Google.SecretManager.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.SecretManager.Failure.Explanation
    }
}
