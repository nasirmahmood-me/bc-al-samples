using System.AI;
using Microsoft.Inventory.Item;

codeunit 50204 "NM Item Desc. Generator"
{
    Access = Internal;

    procedure DraftDescription(ItemNo: Code[20]; UserHint: Text): Text
    var
        Item: Record Item;
        AzureOpenAI: Codeunit "Azure OpenAI";
        AOAIChatMessages: Codeunit "AOAI Chat Messages";
        AOAIChatCompletionParams: Codeunit "AOAI Chat Completion Params";
        AOAIOperationResponse: Codeunit "AOAI Operation Response";
        Endpoint: Text;
        Deployment: Text;
        ApiKey: SecretText;
        Metaprompt: Text;
        GenerationFailedErr: Label 'Copilot could not generate a description. Try again, or write it manually.';
        UserPromptTxt: Label 'Item: %1. Category: %2. Base unit: %3. Notes: %4', Comment = '%1 = Description, %2 = Category, %3 = Base UOM, %4 = User hint';
    begin
        Item.Get(ItemNo);

        IsolatedStorage.Get('AOAIEndpoint', Endpoint);
        IsolatedStorage.Get('AOAIDeployment', Deployment);
        IsolatedStorage.Get('AOAIApiKey', ApiKey);
        IsolatedStorage.Get('ItemDescMetaprompt', Metaprompt);

        AzureOpenAI.SetAuthorization(Enum::"AOAI Model Type"::"Chat Completions", Endpoint, Deployment, ApiKey);
        AzureOpenAI.SetCopilotCapability(Enum::"Copilot Capability"::"NM Item Description Draft");

        AOAIChatCompletionParams.SetMaxTokens(800);
        AOAIChatCompletionParams.SetTemperature(0);

        AOAIChatMessages.SetPrimarySystemMessage(Metaprompt);
        AOAIChatMessages.AddUserMessage(
            StrSubstNo(UserPromptTxt, Item.Description, Item."Item Category Code", Item."Base Unit of Measure", UserHint));

        AzureOpenAI.GenerateChatCompletion(AOAIChatMessages, AOAIChatCompletionParams, AOAIOperationResponse);
        if not AOAIOperationResponse.IsSuccess() then
            Error(GenerationFailedErr);

        exit(AOAIChatMessages.GetLastMessage());
    end;
}
