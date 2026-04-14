// @@iconify-code-gen
import {
  SpaceGrotesk_400Regular,
  SpaceGrotesk_500Medium,
  SpaceGrotesk_600SemiBold,
  SpaceGrotesk_700Bold,
  useFonts,
} from '@expo-google-fonts/space-grotesk'
import { Stack } from 'expo-router'
import * as SplashScreen from 'expo-splash-screen'
import { useEffect, useRef } from 'react'
import { Text, TextInput } from 'react-native'
import { GestureHandlerRootView } from 'react-native-gesture-handler'
import '~/global.css' // Tailwind / NativeWind globals
import { QueryProvider } from '@/context/QueryProvider'
import { AuthProvider } from '@/context/auth-provider'
import { DateProvider } from '@/context/date-context'
import { NotificationProvider } from '@/context/notification-provider'
import { ToastManager } from '@/components/common/ToastManager'

SplashScreen.preventAutoHideAsync()



/** Gán Space Grotesk Regular làm font mặc định cho Text/TextInput */
function registerDefaultTextFamily() {
  const baseStyle = { fontFamily: 'SpaceGrotesk_400Regular' }

  // @ts-ignore
  if (Text.defaultProps) {
    // @ts-ignore
    Text.defaultProps.style = baseStyle
  } else {
    // @ts-ignore
    Text.defaultProps = { style: baseStyle }
  }

  // @ts-ignore
  if (TextInput.defaultProps) {
    // @ts-ignore
    TextInput.defaultProps.style = baseStyle
  } else {
    // @ts-ignore
    TextInput.defaultProps = { style: baseStyle }
  }
}

export default function RootLayout() {
  const didRegisterDefaults = useRef(false)
  const [fontsLoaded, fontError] = useFonts({
    SpaceGrotesk_400Regular,
    SpaceGrotesk_500Medium,
    SpaceGrotesk_600SemiBold,
    SpaceGrotesk_700Bold,
  })

  useEffect(() => {
    if (fontsLoaded || fontError) {
      SplashScreen.hideAsync()
    }
  }, [fontsLoaded, fontError])

  if (fontsLoaded && !didRegisterDefaults.current) {
    registerDefaultTextFamily()
    didRegisterDefaults.current = true
  }

  if (!fontsLoaded && !fontError) {
    return null
  }

  return (
    <GestureHandlerRootView style={{ flex: 1 }}>
      <AuthProvider>
        <QueryProvider>
          <DateProvider>
            <NotificationProvider>
              <ToastManager>
                <Stack screenOptions={{ headerShown: false }} />
              </ToastManager>
            </NotificationProvider>
          </DateProvider>
        </QueryProvider>
      </AuthProvider>
    </GestureHandlerRootView>
  )
}
