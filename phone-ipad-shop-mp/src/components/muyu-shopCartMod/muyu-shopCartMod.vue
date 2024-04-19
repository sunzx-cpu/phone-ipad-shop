<template>
	<view style="width: 100%;display:flex;background-color: #fff;">
		<u-checkbox-group @change="checkbox_change" style="width: 100%;display:flex;">
			<template v-for="(item, index) in props.list" :key="index">
				<view style="width: 100%;display:flex;justify-content:space-between;padding: 15rpx;">
					<view style="display:flex;align-items: center;">
						<u-checkbox active-color="#eb766e" :name="item.id" v-model="item.checked"
							shape="circle" @change="changeCheckbox"></u-checkbox>
						<slot name="img" :src="item.image"></slot>
					</view>
					<view
						style="display:flex;flex-direction: column;justify-content: space-between;margin-left: 20rpx;">
						<slot name="title" :title="item.goodsName"></slot>
						<slot name="price" :price="item.cprice || item.price"></slot>
					</view>
					<view style="display:flex;flex-direction: column;justify-content:flex-end;">
						<u-number-box v-model="item.cartNum" @change="valChange(item)" @minus="addCart(item)" @plus="addCart(item)"></u-number-box>
					</view>
				</view>
			</template>
		</u-checkbox-group>
	</view>
</template>

<script lang="ts" setup>
	import { addShopCart, updateCartChecked } from '@/api/shop'

	const props = defineProps({
		list: {
			type: Array
		},
	})
	const emit = defineEmits(['shopcartmodemits'])

	const db = async (e : any) => {
		emit('shopcartmodemits', e)
	}

	function checkbox_change(e : any) {
		const data = JSON.parse(JSON.stringify(e))
		let list = props.list.filter(f => data.includes(f.id))
		list.forEach((item) => {
			item.checked = true
		})
		dataBack("单选", list);
	}
	
	function changeCheckbox(e) {
		updateCartChecked({
			id: e.name,
			checked: e.value ? 1 : 0
		})
	}
	
	function valChange(e : any) {
		dataBack("数量调整", props.list);
	}
	// 加数量
	function addCart(item) {
		addShopCart({
			goodsId: item.goodsId,
			cartNum: item.cartNum
		})
	}
	//全选
	const checkAll = async() => {
		for (var i in props.list) {
			props.list[i].checked = true;
			await updateCartChecked({
				id: props.list[i].id,
				checked: 1
			})
		}
		dataBack("全选", props.list);
	}
	//取消全选
	const deCheckAll = async() => {
		for (var i in props.list) {
			props.list[i].checked = false;
			await updateCartChecked({
				id: props.list[i].id,
				checked: 0
			})
		}
		dataBack("取消全选", []);
	}
	//数据回传
	function dataBack(e : string, list : []) {
		db({
			'type': e,
			'list': list
		});
	}

	defineExpose({
		checkAll,
		deCheckAll
	})
</script>

<style lang="scss">

</style>