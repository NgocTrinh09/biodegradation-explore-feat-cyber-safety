import AsyncStorage from '@react-native-async-storage/async-storage';
import { createClient } from '@supabase/supabase-js';
import { Database } from '../types/database.types';

// Access environment variables directly in React Native with Expo
const supabaseUrl = 'https://kzmcazjtwuwptqdjavyf.supabase.co';

const supabaseAnonKey = 'sb_publishable_1IRwUiFCe14KMS_DRs2n0Q_B8_Mx_Ev';

export const supabase = createClient<Database>(supabaseUrl, supabaseAnonKey, {
    auth: {
        storage: AsyncStorage,
        autoRefreshToken: true,
        persistSession: true,
        detectSessionInUrl: false,
    },
});
