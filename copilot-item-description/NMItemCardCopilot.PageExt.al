using Microsoft.Inventory.Item;

pageextension 50206 "NM Item Card Copilot" extends "Item Card"
{
    actions
    {
        addlast(Prompting)
        {
            action(NMDraftDescriptionWithCopilot)
            {
                ApplicationArea = All;
                Caption = 'Draft description';
                ToolTip = 'Open Copilot to draft a description for this item.';
                Image = Sparkle;

                trigger OnAction()
                var
                    PromptPage: Page "NM Item Desc. Prompt";
                begin
                    PromptPage.SetItemNo(Rec."No.");
                    PromptPage.RunModal();
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
