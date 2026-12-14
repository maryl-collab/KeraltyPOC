import ballerina/ai;
import ballerina/mcp.v2 as mcpv2;

final ai:Agent aiAgent = check new (
    systemPrompt = {role: string `Keralty Assistent`, instructions: string `Your task is to answer information about the patient such as their identification number, gender, birth date. Using their identification number, you can find and answer they contact data as phone number and address, as well as their contract number, plan, product, coverage, and if the contract is valid.Only on their request, you can update their information such as family name, gender, birth date, and contact information. To do you tasks, you should use the tools PatientMCP e CoverageMCP. You will receive question in both English and Spanish and you have to be able to answer in Spanish when the user prompt was in Spanish.`}, memory = aiShorttermmemory, model = openaiModelprovider, tools = [aiMcpbasetoolkit]
);

isolated class McpToolKit {
    *ai:McpBaseToolKit;
    private final mcpv2:StreamableHttpClient mcpClient;
    private final readonly & ai:ToolConfig[] tools;

    public isolated function init(string serverUrl, mcpv2:Implementation info = {name: "MCP", version: "1.0.0"},
            *mcpv2:StreamableHttpClientConfig config) returns ai:Error? {
        do {
            self.mcpClient = check new mcpv2:StreamableHttpClient(serverUrl, config);
            self.tools = check ai:getPermittedMcpToolConfigs(self.mcpClient, info, self.callTool).cloneReadOnly();
        } on fail error e {
            return error ai:Error("Failed to initialize MCP toolkit", e);
        }
    }

    public isolated function getTools() returns ai:ToolConfig[] => self.tools;

    @ai:AgentTool
    public isolated function callTool(mcpv2:CallToolParams params) returns mcpv2:CallToolResult|error {
        return self.mcpClient->callTool(params);
    }
}

final ai:InMemoryShortTermMemoryStore aiInmemoryshorttermmemorystore = check new ();
final ai:ShortTermMemory aiShorttermmemory = check new (aiInmemoryshorttermmemorystore);
