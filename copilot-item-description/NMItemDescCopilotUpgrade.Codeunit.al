codeunit 50203 "NM Item Desc. Copilot Upgrade"
{
    Subtype = Upgrade;

    trigger OnUpgradePerDatabase()
    var
        CopilotReg: Codeunit "NM Item Desc. Copilot Reg.";
    begin
        CopilotReg.RegisterCapability();
    end;
}
