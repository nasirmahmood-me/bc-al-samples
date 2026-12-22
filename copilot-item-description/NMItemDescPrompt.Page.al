using Microsoft.Inventory.Item;

page 50205 "NM Item Desc. Prompt"
{
    PageType = PromptDialog;
    Extensible = false;
    IsPreview = true;
    Caption = 'Draft item description with Copilot';

    layout
    {
        area(Prompt)
        {
            field(UserHintField; UserHint)
            {
                ApplicationArea = All;
                ShowCaption = false;
                MultiLine = true;
                InstructionalText = 'Add any notes or tone instructions for the item description';
            }
        }

        area(Content)
        {
            field(DraftDescriptionField; DraftDescription)
            {
                ApplicationArea = All;
                Caption = 'Suggested Description';
                MultiLine = true;
            }
        }
    }

    actions
    {
        area(SystemActions)
        {
            systemaction(Generate)
            {
                Caption = 'Generate';
                ToolTip = 'Draft an item description using Copilot.';

                trigger OnAction()
                begin
                    RunGeneration();
                end;
            }
            systemaction(Regenerate)
            {
                Caption = 'Regenerate';
                ToolTip = 'Generate another draft for this item.';

                trigger OnAction()
                begin
                    RunGeneration();
                end;
            }
            systemaction(OK)
            {
                Caption = 'Keep it';
                ToolTip = 'Save the drafted description to the item.';
            }
            systemaction(Cancel)
            {
                Caption = 'Discard it';
                ToolTip = 'Close without changing the item.';
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        Item: Record Item;
    begin
        if (CloseAction = CloseAction::OK) and (DraftDescription <> '') then
            if Item.Get(ItemNo) then begin
                Item.Validate(Description, CopyStr(DraftDescription, 1, MaxStrLen(Item.Description)));
                Item.Modify(true);
            end;
    end;

    procedure SetItemNo(NewItemNo: Code[20])
    begin
        ItemNo := NewItemNo;
    end;

    local procedure RunGeneration()
    var
        Generator: Codeunit "NM Item Desc. Generator";
    begin
        DraftDescription := Generator.DraftDescription(ItemNo, UserHint);
    end;

    var
        ItemNo: Code[20];
        UserHint: Text;
        DraftDescription: Text;
}
