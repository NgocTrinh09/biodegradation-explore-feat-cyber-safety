import { Image, ImageBackground, SafeAreaView, StatusBar, Text, View } from 'react-native'
import React, { useState } from 'react'
import { images } from '@/constants'
import AppButton from '@/components/common/AppButton'
import { useRouter } from 'expo-router'
import { ERouteTable } from '@/constants/route-table'

type Props = {}

type OnboardSlide = {
  title: string
  subtitle: string
  buttonLabel: string
  img: string
}

const SLIDES: OnboardSlide[] = [
  {
    title: `Nhận Diện Nguy Hiểm`,
    subtitle: 'Phát hiện email lừa đảo, link giả và các mối đe dọa trực tuyến.',
    buttonLabel: 'Tiếp theo',
    img: images.ob1
  },
  {
    title: 'Bảo Vệ Bạn Trên Internet',
    subtitle: 'Học cách nhận biết rủi ro và sử dụng Internet an toàn mỗi ngày.',
    buttonLabel: 'Tiếp theo',
    img: images.ob2
  },
  {
    title: 'Học Qua Trải Nghiệm',
    subtitle: 'Tham gia các tình huống thực tế và đưa ra quyết định đúng.',
    buttonLabel: 'Bắt đầu ngay!',
    img: images.ob3
  },
]

const OnboardScreen = ({}: Props) => {
  const router = useRouter()
  const [currentIndex, setCurrentIndex] = useState(0)

  const handleNext = () => {
    const isLast = currentIndex === SLIDES.length - 1
    if (isLast) {
      router.push(ERouteTable.SIGIN_IN)
      return
    }
    setCurrentIndex((prev) => Math.min(prev + 1, SLIDES.length - 1))
  }

  const slide = SLIDES[currentIndex]

  return (
    <View className="flex-1">
      <View className="flex-1 bg-secondary-50">
        <SafeAreaView className="flex-1" style={{ paddingTop: StatusBar.currentHeight }}>
          <View className="flex-1 w-full px-8 pb-8 justify-end">
            {/* Text block */}
            <Image source={slide.img} className="w-full h-[393px] mb-10" />
            <View className="mb-10">
              <Text className="text-5xl leading-[48px] max-w-[70%] font-bold text-primary text-left">
                {slide.title}
              </Text>
              <Text className="text-base text-primary text-left mt-1">
                {slide.subtitle}
              </Text>
            </View>

            {/* Pagination dots */}
            <View className="flex-row items-center space-x-2 mb-6">
              {SLIDES.map((_, index) => {
                const isActive = index === currentIndex
                return (
                  <View
                    key={index}
                    className={`ml-1 rounded-full ${
                      isActive ? 'bg-[#F47575] w-6 h-2' : 'bg-primary w-2 h-2'
                    }`}
                  />
                )
              })}
            </View>

            {/* Action button */}
            <AppButton
              title={slide.buttonLabel}
              onPress={handleNext}
              className="mt-2 h-14"
            />
          </View>
        </SafeAreaView>
      </View>
    </View>
  )
}

export default OnboardScreen
