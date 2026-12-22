using System.AI;
using System.Environment;

codeunit 50201 "NM Item Desc. Copilot Reg."
{
    Access = Internal;

    procedure RegisterCapability()
    var
        EnvironmentInformation: Codeunit "Environment Information";
        CopilotCapability: Codeunit "Copilot Capability";
        LearnMoreUrlTxt: Label 'https://nasirmahmood.me/build-copilot-capability-al-business-central/', Locked = true;
    begin
        if not EnvironmentInformation.IsSaaSInfrastructure() then
            exit;

        if CopilotCapability.IsCapabilityRegistered(Enum::"Copilot Capability"::"NM Item Description Draft") then
            exit;

        // Custom Billed expects your own Azure OpenAI resource in production.
        CopilotCapability.RegisterCapability(
            Enum::"Copilot Capability"::"NM Item Description Draft",
            Enum::"Copilot Availability"::Preview,
            Enum::"Copilot Billing Type"::"Custom Billed",
            LearnMoreUrlTxt);
    end;
}
