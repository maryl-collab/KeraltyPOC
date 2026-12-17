import ballerinax/ai.openai;

final openai:ModelProvider openaiModelprovider = check new (openAiApiKey, "gpt-4o-mini", "https://api.openai.com/v1");
final McpToolKit aiMcpbasetoolkit = check new ("https://04d58ca3-6f2a-448a-94a3-12c384ca55a7-prod.e1-us-east-azure.bijiraapis.dev/ai-poc/patient-mcp/v1.0/mcp", auth = {
    tokenUrl: "https://04d58ca3-6f2a-448a-94a3-12c384ca55a7-prod.e1-us-east-azure.choreosts.dev/oauth2/token",
    clientId: clientID,
    clientSecret: ClientSecret
});

