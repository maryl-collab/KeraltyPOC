import ballerina/mcp.v2;
import ballerinax/ai.openai;

final openai:ModelProvider openaiModelprovider = check new (openAiApiKey, "gpt-4o-mini", "https://api.openai.com/v1");
final McpToolKit aiMcpbasetoolkit = check new ("https://04d58ca3-6f2a-448a-94a3-12c384ca55a7-dev.e1-us-east-azure.bijiraapis.dev/ai-poc/patientmcpv3/v1.0", httpConfig = {
    auth: {
        username: clientID,
        password: ClientSecret
    }
});
