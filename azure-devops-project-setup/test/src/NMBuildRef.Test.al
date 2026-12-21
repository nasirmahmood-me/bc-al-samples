codeunit 50150 "NM Build Ref Test"
{
    Subtype = Test;
    TestPermissions = Disabled;

    [Test]
    procedure BuildReferenceIsStoredOnCustomer()
    var
        Customer: Record Customer;
    begin
        Customer.Init();
        Customer."No." := 'NM-TEST-001';
        Customer."NM Build Reference" := 'REL-2026-01';
        Customer.Insert();

        Customer.Get('NM-TEST-001');
        if Customer."NM Build Reference" <> 'REL-2026-01' then
            Error('Build Reference was not saved on the customer.');
    end;
}
