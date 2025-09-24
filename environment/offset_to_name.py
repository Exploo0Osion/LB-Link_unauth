import idaapi
import idautils

def convert_offsets_to_names_with_ptr():
    # 遍历所有段
    for ea in idautils.Segments():
        seg = idaapi.getseg(ea)
        if seg:
            # 遍历段中的每个指令或数据
            for head in idautils.Heads(seg.start_ea, seg.end_ea):
                flags = idaapi.get_full_flags(head)
                # 检查是否为偏移量（例如 .word 数据）
                if idaapi.is_off0(flags) or idaapi.is_off1(flags):
                    # 获取偏移量指向的地址
                    offset = idaapi.get_dword(head)
                    # 获取该地址对应的名称
                    name = idaapi.get_name(offset)
                    if name:
                        # 在名称后面加上 _ptr
                        ptr_name = name + "_ptr"
                        # 将新名称应用到当前地址
                        idaapi.set_name(head, ptr_name, idaapi.SN_NOWARN)
                        print(f"Converted {hex(head)} to {ptr_name}")
                    else:
                        print(f"No name found for offset at {hex(head)}")

# 运行脚本
convert_offsets_to_names_with_ptr()