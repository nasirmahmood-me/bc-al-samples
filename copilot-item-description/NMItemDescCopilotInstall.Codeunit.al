codeunit 50202 "NM Item Desc. Copilot Install"
{
    Subtype = Install;

    trigger OnInstallAppPerDatabase()
    var
        CopilotReg: Codeunit "NM Item Desc. Copilot Reg.";
    begin
        CopilotReg.RegisterCapability();
    end;
}
