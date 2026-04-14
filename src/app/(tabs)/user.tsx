import React, { useMemo, useState } from 'react'
import { ActivityIndicator, Alert, Image, Modal, SafeAreaView, ScrollView, Text, TouchableOpacity, View } from 'react-native'
import { Ionicons } from '@expo/vector-icons'
import { useQueryClient } from '@tanstack/react-query'
import { router } from 'expo-router'
import { useAuth } from '@/context/auth-provider'
import { useProfile } from '@/hooks/useProfile'
import { AuthService } from '@/services/auth.service'
import { getAvatarSource } from '@/utils/avatar'
import AppButton from '@/components/common/AppButton'
import IconStar from '~/assets/icons/home/star'

export default function UserScreen() {
  const { user } = useAuth()
  const { profile } = useProfile()
  const queryClient = useQueryClient()

  const [showLogoutModal, setShowLogoutModal] = useState(false)
  const [isLoggingOut, setIsLoggingOut] = useState(false)

  const points = useMemo(() => profile?.total_points ?? 0, [profile?.total_points])

  const handleLogout = async () => {
    setIsLoggingOut(true)
    try {
      await AuthService.signOut()
      await queryClient.clear()
      setShowLogoutModal(false)
      router.replace('/sign-in')
    } catch (e: any) {
      Alert.alert('Loi', e?.message ?? 'Khong the dang xuat')
    } finally {
      setIsLoggingOut(false)
    }
  }

  if (!user) {
    return (
      <SafeAreaView className="flex-1 bg-[#FFF7ED] items-center justify-center px-6">
        <Text className="text-xl font-bold text-[#1F2937] text-center">Cần đăng nhập</Text>
        <Text className="text-gray-600 mt-2 text-center font-medium">
          Vui lòng đăng nhập để xem thông tin tài khoản.
        </Text>
      </SafeAreaView>
    )
  }

  if (!profile) {
    return (
      <View className="flex-1 bg-[#FFF7ED] items-center justify-center">
        <ActivityIndicator size="large" color="#2BB08F" />
      </View>
    )
  }

  return (
    <SafeAreaView className="flex-1 bg-[#FFF7ED]">
      <ScrollView showsVerticalScrollIndicator={false} contentContainerStyle={{ paddingBottom: 30 }}>
      <View className="px-4 pt-16">
        <View className="flex-row items-center justify-between">
          <View className="flex-row items-center">
            <View className="w-14 h-14 rounded-full bg-[#E9E0FF] items-center justify-center overflow-hidden">
              <Image
                source={getAvatarSource(profile.avatar_url, profile.username ?? 'Player')}
                style={{ width: 54, height: 54, borderRadius: 27 }}
              />
            </View>
            <View className="ml-3">
              <Text className="text-[#7A7A7A] text-sm font-medium">Xin chào!</Text>
              <Text className="text-[#1F2937] text-lg font-semibold">
                {profile.username ?? 'Player'} 👋
              </Text>
            </View>
          </View>

          <View
            className="bg-white rounded-full px-4 py-2 flex-row items-center"
            style={{ borderWidth: 1, borderColor: '#ECECEC' }}
          >
            <Text className="text-[#1F2937] font-semibold text-xl">{points.toLocaleString()}</Text>
            <Text className="ml-1 text-[22px]">
              <IconStar />
            </Text>
          </View>
        </View>

        <Text className="text-[#1F2937] text-5xl font-bold mt-7">Cá nhân</Text>
      </View>

      <View className="mx-4 mt-4 rounded-[36px] bg-[#7CC9F3] px-4 py-5">
        <MenuRow icon="person-outline" label="Chỉnh sửa hồ sơ" onPress={() => router.push('/account-profile' as any)} />
        <MenuRow icon="lock-closed-outline" label="Đổi mật khẩu" onPress={() => router.push('/account-password' as any)} />
        <MenuRow icon="alert-circle-outline" label="Giới thiệu" onPress={() => router.push('/account-about' as any)} />
        <MenuRow icon="document-text-outline" label="Điều khoản & Điều kiện" onPress={() => router.push('/account-terms' as any)} />
        <MenuRow icon="shield-checkmark-outline" label="Chính sách bảo mật" onPress={() => router.push('/account-privacy' as any)} />
        <MenuRow icon="desktop-outline" label="Liên hệ & Hỗ trợ" onPress={() => router.push('/account-support' as any)} />
        <MenuRow
          icon="log-out-outline"
          label="Đăng xuất"
          onPress={() => setShowLogoutModal(true)}
          danger
        />
      </View>
      </ScrollView>

      <Modal
        visible={showLogoutModal}
        transparent
        animationType="fade"
        onRequestClose={() => setShowLogoutModal(false)}
      >
        <View
          className="flex-1"
          style={{
            backgroundColor: 'rgba(0,0,0,0.42)',
            justifyContent: 'center',
            paddingHorizontal: 20,
          }}
        >
          <View className="bg-[#FFF7ED] rounded-[26px] p-6">
            <TouchableOpacity
              className="absolute top-4 right-4 z-10"
              onPress={() => setShowLogoutModal(false)}
              disabled={isLoggingOut}
            >
              <Ionicons name="close" size={35} color="#1F2937" />
            </TouchableOpacity>
            <Text className="text-center text-[#1F2937] text-3xl font-bold mt-3">
              Đăng xuất?
            </Text>
            <Text className="text-center text-[#6B7280] mt-3 font-medium">
              Bạn có chắc chắn muốn đăng xuất không?
            </Text>
            <View className="mt-8">
              <AppButton
                title={isLoggingOut ? 'Đang xử lý...' : 'Đăng xuất'}
                onPress={handleLogout}
                disabled={isLoggingOut}
                className="min-h-14 bg-[#162338]"
              />
            </View>
          </View>
        </View>
      </Modal>
    </SafeAreaView>
  )
}

function MenuRow({
  icon,
  label,
  onPress,
  danger = false,
}: {
  icon: keyof typeof Ionicons.glyphMap
  label: string
  onPress: () => void
  danger?: boolean
}) {
  return (
    <TouchableOpacity
      onPress={onPress}
      activeOpacity={0.85}
      className="bg-white rounded-full px-4 py-4 mb-3"
    >
      <View className="flex-row items-center">
        <Ionicons name={icon} size={26} color={danger ? '#E25B46' : '#2E2E2E'} />
        <Text
          className="ml-3 leading-[40px] font-semibold"
          style={{ color: danger ? '#E25B46' : '#2E2E2E' }}
        >
          {label}
        </Text>
      </View>
    </TouchableOpacity>
  )
}

