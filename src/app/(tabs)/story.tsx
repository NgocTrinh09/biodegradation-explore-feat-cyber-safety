import React from 'react'
import {
  ActivityIndicator,
  Image,
  SafeAreaView,
  ScrollView,
  Text,
  View,
} from 'react-native'
import { useQuery } from '@tanstack/react-query'
import { CyberSafetyGameService } from '@/services/cyberSafetyGame.service'
import { getAvatarSource } from '@/utils/avatar'
import { useAuth } from '@/context/auth-provider'
import { useProfile } from '@/hooks/useProfile'
import IconStar20 from '~/assets/icons/home/star20'

export default function LeaderboardScreen() {
  const { user } = useAuth()
  const { profile } = useProfile()

  const { data, isLoading } = useQuery({
    queryKey: ['leaderboard'],
    queryFn: () => CyberSafetyGameService.getTopLeaderboard(50),
  })

  const profiles = data ?? []
  const topThree = [profiles[1], profiles[0], profiles[2]].filter(Boolean)
  const rankedList = profiles.map((p, idx) => ({ ...p, rank: idx + 1 }))

  const currentUserRanked = profiles.findIndex((p) => p.id === user?.id)
  const currentUserRank = currentUserRanked >= 0 ? currentUserRanked + 1 : null
  const currentUserPoints =
    currentUserRanked >= 0 ? profiles[currentUserRanked]?.total_points ?? 0 : profile?.total_points ?? 0
  const currentUserName =
    currentUserRanked >= 0
      ? profiles[currentUserRanked]?.username ?? 'Ban'
      : profile?.username ?? 'Ban'
  const currentUserAvatar =
    currentUserRanked >= 0
      ? profiles[currentUserRanked]?.avatar_url ?? null
      : profile?.avatar_url ?? null

  const rankLabel = (rank: number) => {
    if (rank === 1) return '1st'
    if (rank === 2) return '2nd'
    if (rank === 3) return '3rd'
    return `${rank}th`
  }

  if (isLoading) {
    return (
      <View className="flex-1 items-center justify-center bg-[#FFF7ED]">
        <ActivityIndicator size="large" color="#2BB08F" />
      </View>
    )
  }

  return (
    <SafeAreaView className="flex-1 bg-[#FFF7ED]">
      <View className="flex-1">
        <View className="px-4 pt-16">
          <View className="flex-row items-end justify-center">
            {topThree.map((p, index) => {
              const isFirst = p.id === profiles[0]?.id
              const isSecond = p.id === profiles[1]?.id
              const rank = isFirst ? 1 : isSecond ? 2 : 3
              const pillarColor = isFirst ? '#9F8CF3' : isSecond ? '#15C2AD' : '#EE777E'
              const pillarHeight = isFirst ? 140 : isSecond ? 112 : 96

              return (
                <View key={p.id} className="items-center" style={{ marginHorizontal: 6 }}>
                  <Text
                    className="font-bold text-4xl"
                    style={{
                      color: isFirst ? '#9F8CF3' : isSecond ? '#15C2AD' : '#EE777E',
                    }}
                  >
                    {rankLabel(rank)}
                  </Text>
                  <Text className="text-[#1F2937] text-lg font-medium mt-1" numberOfLines={1}>
                    {p.username ?? 'User name'}
                  </Text>

                  <Image
                    source={getAvatarSource(p.avatar_url, p.username ?? 'User')}
                    style={{ width: 64, height: 64, borderRadius: 32, marginTop: 8 }}
                  />
                  <View
                    className="w-[104px] rounded-3xl items-center justify-start pt-5 mt-4"
                    style={{ height: pillarHeight, backgroundColor: pillarColor }}
                  >
                    <Text className="text-white font-bold">
                      {(p.total_points ?? 0).toLocaleString()}
                    </Text>
                  </View>
                </View>
              )
            })}
          </View>
        </View>

        <View className="h-1 bg-[#1C2A3B] mx-6 rounded-full" />

        <View className="flex-1 mb-16 mx-4 mt-5 rounded-[36px] bg-[#1C2A3B] px-4 pt-5 overflow-hidden">
          <ScrollView 
            showsVerticalScrollIndicator={false}
            contentContainerStyle={{ paddingBottom: 80 }}
          >
            <View className="gap-3">
              {rankedList.map((p) => (
                <View key={p.id} className="bg-white rounded-full px-3 py-3">
                  <View className="flex-row items-center">
                    <Image
                      source={getAvatarSource(p.avatar_url, p.username ?? 'User')}
                      style={{ width: 52, height: 52, borderRadius: 26 }}
                    />

                    <View className="flex-1 ml-3">
                      <Text className="text-[#15A79A] font-semibold text-sm">
                        {rankLabel(p.rank)}
                      </Text>
                      <Text className="text-[#1F2937] font-semibold text-sm">
                        {p.username ?? 'User name'}
                      </Text>
                    </View>

                    <Text className="text-[#9F8CF3] font-bold mr-1">
                      {(p.total_points ?? 0).toLocaleString()}
                    </Text>
                    <IconStar20 />
                  </View>
                </View>
              ))}
            </View>
          </ScrollView>
        </View>
      </View>

      <View className="absolute left-4 right-4 bottom-32">
        <View className="bg-[#04947A] rounded-full px-4 py-3">
          <View className="flex-row items-center">
            <Image
              source={getAvatarSource(currentUserAvatar, currentUserName)}
              style={{ width: 52, height: 52, borderRadius: 26 }}
            />
            <View className="flex-1 ml-3">
              <Text className="text-white text-sm font-semibold">
                {currentUserRank ? rankLabel(currentUserRank) : '-'}
              </Text>
              <Text className="text-white text-sm font-semibold">
                Bạn
              </Text>
            </View>
            <Text className="text-white font-bold mr-1">
              {currentUserPoints.toLocaleString()}
            </Text>
            <IconStar20 />
          </View>
        </View>
      </View>
    </SafeAreaView>
  )
}

