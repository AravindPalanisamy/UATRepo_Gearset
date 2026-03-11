trigger demo3 on Account (before insert) {
    if(trigger.isbefore && trigger.isInsert){
        for (Account acc: trigger.new){
            if(acc.Phone ==null && acc.Name ==null){
                acc.addError('Account cant not be created without phone and name');
            }
        }
    }
   
}