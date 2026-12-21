tableextension 50101 "NM Customer Build Ref" extends Customer
{
    fields
    {
        // Free-text reference the team can fill in to trace a record back to a release or work item.
        field(50100; "NM Build Reference"; Code[20])
        {
            Caption = 'Build Reference';
            DataClassification = CustomerContent;
        }
    }
}
