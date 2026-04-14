import React, { useEffect, useMemo, useState } from 'react'
import {
  ActivityIndicator,
  Text,
  TouchableOpacity,
  View,
} from 'react-native'
import { Image } from 'expo-image'
import { router } from 'expo-router'
import {
  PanGestureHandler,
  PanGestureHandlerStateChangeEvent,
  State,
} from 'react-native-gesture-handler'
import { useQuery } from '@tanstack/react-query'
import { useProfile } from '@/hooks/useProfile'
import { useAuth } from '@/context/auth-provider'
import { CyberSafetyGameService } from '@/services/cyberSafetyGame.service'
import type { Lesson } from '@/services/cyberSafetyGame.service'
import { getAvatarSource } from '@/utils/avatar'
import { Ionicons } from '@expo/vector-icons'
import IconStar from '~/assets/icons/home/star'

const categoriesBackGround = ['#7DCAF6', '#FFDA57', '#00917A', '#A293FF', '#FFBBF4']

export default function Home() {
  const { user } = useAuth()
  const { profile } = useProfile()

  const { data: categories, isLoading: categoriesLoading } = useQuery({
    queryKey: ['cyber-categories'],
    queryFn: () => CyberSafetyGameService.getCategories(),
  })

  const { data: lessons, isLoading: lessonsLoading } = useQuery({
    queryKey: ['cyber-lessons'],
    queryFn: () => CyberSafetyGameService.getLessons(),
  })

  const [activeCategoryId, setActiveCategoryId] = useState<string | null>(null)

  useEffect(() => {
    if (!activeCategoryId && categories?.length) {
      setActiveCategoryId(categories[0].id)
    }

    // Prefetch all category images to ensure smooth tab switching
    if (categories?.length) {
      const urls = categories
        .map((c) => (c as any).image_url)
        .filter(Boolean) as string[]
      if (urls.length > 0) {
        Image.prefetch(urls)
      }
    }
  }, [activeCategoryId, categories])

  const lessonsByCategory = useMemo(() => {
    const map = new Map<string, Lesson[]>()
    for (const l of lessons ?? []) {
      const list = map.get(l.category_id) ?? []
      list.push(l)
      map.set(l.category_id, list)
    }
    return map
  }, [lessons])

  const selectedLessons: Lesson[] = activeCategoryId
    ? lessonsByCategory.get(activeCategoryId) ?? []
    : []

  const featuredLesson = selectedLessons[0] ?? null
  const activeCategory = useMemo(
    () => categories?.find((c) => c.id === activeCategoryId) ?? null,
    [categories, activeCategoryId]
  )
  const activeCategoryIndex = useMemo(() => {
    if (!categories?.length || !activeCategoryId) return 0
    const idx = categories.findIndex((c) => c.id === activeCategoryId)
    return idx >= 0 ? idx : 0
  }, [categories, activeCategoryId])
  const changeCategoryByStep = (step: 1 | -1) => {
    if (!categories?.length) return
    const nextIndex = activeCategoryIndex + step
    if (nextIndex < 0 || nextIndex >= categories.length) return
    setActiveCategoryId(categories[nextIndex].id)
  }

  const getFormattedTitle = (name: string) => {
    const mapping: Record<string, string> = {
      'An toàn tài khoản': 'An toàn\ntài khoản',
      'Nhận diện lừa đảo': 'Nhận diện\nlừa đảo',
      'Quyền riêng tư trên mạng xã hội': 'Quyền riêng tư\ntrên mạng xã hội',
      'An toàn khi dùng Wi-Fi công cộng': 'An toàn khi dùng\nWi-Fi công cộng',
      'Bảo vệ dữ liệu cá nhân': 'Bảo vệ\ndữ liệu cá nhân',
    }
    return mapping[name] || name
  }

  const onCardSwipeStateChange = (event: PanGestureHandlerStateChangeEvent) => {
    const { oldState, state, translationX, translationY } = event.nativeEvent
    if (oldState !== State.ACTIVE || state !== State.END) return
    if (Math.abs(translationX) < 50 || Math.abs(translationY) > 35) return
    if (translationX < 0) {
      changeCategoryByStep(1)
      return
    }
    changeCategoryByStep(-1)
  }

  const greetingName = profile?.username || user?.email?.split('@')[0] || 'Người chơi'
  const totalPoints = profile?.total_points ?? 0

  const featuredImageUri = useMemo(() => {
    const categoryImage = (activeCategory as { image_url?: string | null } | null)
      ?.image_url
    if (categoryImage) return categoryImage
    if (!featuredLesson) return null
    const extra = featuredLesson as Lesson & {
      image_url?: string | null
      thumbnail_url?: string | null
      cover_url?: string | null
    }
    return extra.image_url ?? extra.thumbnail_url ?? extra.cover_url ?? null
  }, [activeCategory, featuredLesson])

  if (categoriesLoading || lessonsLoading) {
    return (
      <View className="flex-1 items-center justify-center bg-[#F2EFE8]">
        <ActivityIndicator size="large" color="#2BB08F" />
      </View>
    )
  }

  return (
    <View className="flex-1 bg-[#F2EFE8] px-4 pt-16">
      <View className="flex-row items-center justify-between">
        <TouchableOpacity
          className="flex-row items-center"
          onPress={() => router.push('/user')}
          activeOpacity={0.8}
        >
          <View
            className="w-11 h-11 rounded-full bg-[#E9E0FF] items-center justify-center mr-3 overflow-hidden"
          >
            {profile?.avatar_url ? (
              <Image
                source={getAvatarSource(profile.avatar_url, profile.username ?? 'Player')}
                contentFit="cover"
                style={{ width: 44, height: 44, borderRadius: 22 }}
              />
            ) : (
              <Ionicons name="person" size={20} color="#6B7280" />
            )}
          </View>
          <View>
            <Text className="text-[#7A7A7A] text-sm font-medium">Xin chao!</Text>
            <Text className="text-[#1F2937] text-lg font-bold leading-tight">
              {greetingName} 👋
            </Text>
          </View>
        </TouchableOpacity>

        <TouchableOpacity
          className="bg-white rounded-full px-4 py-3 flex-row items-center"
          style={{ borderWidth: 1, borderColor: '#E5E7EB' }}
          activeOpacity={0.85}
        >
          <Text className="text-[#1F2937] font-semibold text-lg mr-2">{totalPoints.toLocaleString()}</Text>
          <IconStar />
        </TouchableOpacity>
      </View>

      <View className="mt-5">
        <Text className="text-[#1F2937] text-[48px] leading-[56px] font-bold">
          Cyber Safety
        </Text>
        <Text className="text-[#1F2937] text-[48px] leading-[56px] font-bold">
          Training Game
        </Text>
      </View>

      <PanGestureHandler onHandlerStateChange={onCardSwipeStateChange}>
        <View className="flex-1">
          <TouchableOpacity
            activeOpacity={0.9}
            disabled={!activeCategoryId}
            onPress={() => {
              if (!activeCategoryId) return
              router.push({
                pathname: '/category-lessons',
                params: { categoryId: activeCategoryId },
              })
            }}
            className="mt-6 rounded-[34px] overflow-hidden"
            style={{
              flex: 1,
              backgroundColor:
                categoriesBackGround[activeCategoryIndex % categoriesBackGround.length],
            }}
          >
            {activeCategoryId && featuredLesson ? (
              <>
                <View className="px-6 pt-6">
                  <Text
                    className="text-[#1F2937] text-5xl leading-[52px] font-bold"
                    numberOfLines={2}
                  >
                    {getFormattedTitle(activeCategory?.name ?? '')}
                  </Text>
                </View>

                <View className="flex-1 items-center justify-end overflow-hidden">
                  {featuredImageUri ? (
                    <Image
                      source={{ uri: featuredImageUri }}
                      contentFit="contain"
                      transition={400}
                      recyclingKey={featuredImageUri}
                      style={{ 
                        width: '100%', 
                        height: '100%', 
                        transform: [{ scale: 1.15 }, { translateY: 22 }] 
                      }}
                    />
                  ) : (
                    <View className="w-[88%] h-[210px] rounded-[28px] bg-[#A78BFA33] items-center justify-center">
                      <Ionicons name="shield-checkmark-outline" size={72} color="#312E81" />
                      <Text className="text-[#312E81] mt-2 font-semibold text-base">
                        Cho anh tu Supabase sau
                      </Text>
                    </View>
                  )}
                </View>

                <View className="absolute bottom-6 right-6">
                  <View className="w-14 h-14 rounded-full bg-[#162338] items-center justify-center">
                    <Ionicons className="rotate-45" name="arrow-up" size={23} color="#fff" />
                  </View>
                </View>
              </>
            ) : (
              <View className="flex-1 items-center justify-center px-6">
                <Text className="text-[#1F2937] text-xl font-semibold text-center">
                  Chua co bai hoc cho danh muc nay
                </Text>
              </View>
            )}
          </TouchableOpacity>
        </View>
      </PanGestureHandler>

      <View className="mt-6 flex-row items-center justify-center">
        {(categories ?? []).map((category, index) => {
          const selected = category.id === activeCategoryId
          return (
            <TouchableOpacity
              key={category.id}
              onPress={() => setActiveCategoryId(category.id)}
              activeOpacity={0.8}
              className="mx-1"
              accessibilityLabel={`Chuyen sang danh muc ${category.name}`}
            >
              <View
                className={`rounded-full ${selected ? 'w-6 h-2.5' : 'w-2.5 h-2.5'}`}
                style={{
                  backgroundColor: selected ? '#F47575' : '#212B36',
                  opacity: selected ? 1 : 0.85,
                }}
              />
            </TouchableOpacity>
          )
        })}
      </View>

      <View className="h-32" />
    </View>
  )
}
